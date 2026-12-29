import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

import '../../models/app_preferences.dart';
import '../../models/proxy_mode.dart';
import '../storage/preferences_store.dart';
import 'http2_client.dart';
import 'network_proxy.dart';
import 'proxy_endpoint.dart';
import 'proxy_probe.dart';

enum LinkType { unknown, offline, wifi, mobile, other }

enum ProbeFailure { timeout, certificate, authentication, unreachable, service }

/// Only user-saved HTTP endpoints are compared. Each comparison client is
/// isolated from the active proxy, session cookies and stored credentials.
class NetworkOptions extends ChangeNotifier {
  final PreferencesStore _store;
  final Future<Duration> Function(ProxyEndpoint?) _measure;
  NetworkOptions(
    this._store, {
    Future<Duration> Function(ProxyEndpoint?)? measure,
  }) : _measure = measure ?? _probe {
    try {
      final data = jsonDecode(_store.networkOptionsJson);
      if (data is! Map) return;
      saver = data['saver'] == true;
      autoTest = data['autoTest'] == true;
      autoSelect = data['autoSelect'] == true;
      wifiHigh = data['wifiHigh'] == true;
      mobileHigh = data['mobileHigh'] == true;
      final saved = data['profiles'];
      if (saved is List) {
        for (final raw in saved.whereType<String>()) {
          final endpoint = parse(raw);
          if (endpoint != null && !profiles.contains(endpoint)) {
            profiles.add(endpoint);
          }
          if (profiles.length == maxProfiles) break;
        }
      }
    } on FormatException {
      // Ignore damaged data without touching other preferences.
    }
  }

  static const maxProfiles = 8;
  final profiles = <ProxyEndpoint>[];
  final results = <ProxyEndpoint, Duration?>{};
  LinkType link = LinkType.unknown;
  bool saver = false, autoTest = false, wifiHigh = false, mobileHigh = false;
  bool autoSelect = false;
  bool testing = false, comparing = false;
  Duration? latency;
  ProbeFailure? failure;
  int _revision = 0;
  bool get preferHigh =>
      !saver &&
      switch (link) {
        LinkType.wifi => wifiHigh,
        LinkType.mobile => mobileHigh,
        _ => false,
      };

  static ProxyEndpoint? parse(String value) {
    final raw = value.trim().replaceFirst(
      RegExp('^http://', caseSensitive: false),
      '',
    );
    if (!RegExp(r'^[a-zA-Z0-9._-]+:[0-9]{1,5}$').hasMatch(raw)) return null;
    return ProxyEndpoint.tryParse(raw);
  }

  void update({
    bool? select,
    bool? saveData,
    bool? automatic,
    bool? wifi,
    bool? mobile,
  }) {
    autoSelect = select ?? autoSelect;
    saver = saveData ?? saver;
    autoTest = automatic ?? autoTest;
    wifiHigh = wifi ?? wifiHigh;
    mobileHigh = mobile ?? mobileHigh;
    unawaited(
      _store.setNetworkOptionsJson(
        jsonEncode({
          'saver': saver,
          'autoTest': autoTest,
          'autoSelect': autoSelect,
          'wifiHigh': wifiHigh,
          'mobileHigh': mobileHigh,
          'profiles': profiles.map((e) => e.toString()).toList(),
        }),
      ),
    );
    notifyListeners();
    if (select == false) invalidate();
    if (automatic == true) unawaited(testCurrent());
  }

  bool add(String raw) {
    final endpoint = parse(raw);
    if (endpoint == null ||
        profiles.contains(endpoint) ||
        profiles.length >= maxProfiles) {
      return false;
    }
    invalidate();
    profiles.add(endpoint);
    update();
    return true;
  }

  void remove(ProxyEndpoint endpoint) {
    invalidate();
    profiles.remove(endpoint);
    if (profiles.length < 2) autoSelect = false;
    update();
  }

  void invalidate() {
    _revision++;
    latency = null;
    failure = null;
    comparing = testing = false;
    results.clear();
    notifyListeners();
  }

  bool blocked(AppPreferences p) =>
      p.gateway.enabled ||
      p.gateway.automatic ||
      p.proxyUsername.isNotEmpty ||
      _store.proxyPassword.isNotEmpty;

  bool canCompareAutomatically(AppPreferences p) =>
      !blocked(p) &&
      p.proxyMode == ProxyMode.manual &&
      profiles.length >= 2 &&
      profiles.contains(ProxyEndpoint(p.proxyHost, p.proxyPort));

  Future<void> networkChanged(
    List<ConnectivityResult> types, {
    AppPreferences Function()? current,
    void Function(AppPreferences)? apply,
  }) async {
    link = types.contains(ConnectivityResult.wifi)
        ? LinkType.wifi
        : types.contains(ConnectivityResult.mobile)
        ? LinkType.mobile
        : types.contains(ConnectivityResult.none)
        ? LinkType.offline
        : types.isEmpty
        ? LinkType.unknown
        : LinkType.other;
    invalidate();
    final initial = current?.call();
    if (autoSelect && initial != null && canCompareAutomatically(initial)) {
      final winner = await fastest();
      if (winner == null && autoTest && results.isNotEmpty) {
        await testCurrent();
        return;
      }
      if (winner == null ||
          !autoSelect ||
          current?.call() != initial ||
          blocked(initial)) {
        return;
      }
      apply?.call(
        initial.copyWith(proxyHost: winner.host, proxyPort: winner.port),
      );
    }
    if (autoTest) await testCurrent();
  }

  static Future<Duration> _probe(ProxyEndpoint? endpoint) async {
    if (endpoint == null) return ProxyProbe.run();
    final route = NetworkProxy();
    await route.configure(
      mode: ProxyMode.manual,
      proxyHost: endpoint.host,
      proxyPort: endpoint.port,
    );
    final client = appHttpClient(proxy: route, freshConnection: true);
    try {
      return await ProxyProbe.run(client: client);
    } finally {
      client.close();
    }
  }

  static ProbeFailure classify(Object e) {
    if (e is TimeoutException) return ProbeFailure.timeout;
    if (e is TlsException ||
        e.toString().contains('CERTIFICATE_VERIFY_FAILED')) {
      return ProbeFailure.certificate;
    }
    if (e.toString().contains('407')) return ProbeFailure.authentication;
    if (e is SocketException || e.toString().contains('SocketException')) {
      return ProbeFailure.unreachable;
    }
    return ProbeFailure.service;
  }

  Future<void> testCurrent() async {
    if (testing || comparing || link == LinkType.offline) return;
    final token = ++_revision;
    testing = true;
    failure = null;
    latency = null;
    notifyListeners();
    try {
      final elapsed = await _measure(null);
      if (token == _revision) latency = elapsed;
    } catch (e) {
      if (token == _revision) failure = classify(e);
    } finally {
      if (token == _revision) {
        testing = false;
        notifyListeners();
      }
    }
  }

  Future<ProxyEndpoint?> fastest() async {
    if (testing || comparing || link == LinkType.offline || profiles.isEmpty) {
      return null;
    }
    final token = ++_revision;
    comparing = true;
    results.clear();
    notifyListeners();
    final times = await Future.wait(
      profiles.map((endpoint) async {
        try {
          return await _measure(endpoint);
        } catch (_) {
          return null;
        }
      }),
    );
    if (token != _revision) return null;
    ProxyEndpoint? best;
    for (final (i, time) in times.indexed) {
      final endpoint = profiles[i];
      results[endpoint] = time;
      if (time != null && (best == null || time < results[best]!)) {
        best = endpoint;
      }
    }
    comparing = false;
    notifyListeners();
    return best;
  }

  @override
  void dispose() {
    _revision++;
    super.dispose();
  }
}
