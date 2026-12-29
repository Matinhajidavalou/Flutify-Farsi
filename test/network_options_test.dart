import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutify_app/l10n/app_locale.dart';
import 'package:flutify_app/models/app_preferences.dart';
import 'package:flutify_app/models/proxy_mode.dart';
import 'package:flutify_app/providers/preferences_provider.dart';
import 'package:flutify_app/services/network/network_options.dart';
import 'package:flutify_app/services/network/network_proxy.dart';
import 'package:flutify_app/services/protocol/track_playback_media.dart';
import 'package:flutify_app/services/storage_service.dart';
import 'package:flutify_app/ui/screens/settings/sections/network_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  late PreferencesStore store;
  setUp(() => store = PreferencesStore(MemoryKeyValueStore()));

  test(
    'quality follows connectivity, saver overrides both and settings persist',
    () async {
      final n = NetworkOptions(store);
      n.update(wifi: true);
      await n.networkChanged([ConnectivityResult.wifi]);
      expect(n.preferHigh, isTrue);
      await n.networkChanged([ConnectivityResult.mobile]);
      expect(n.preferHigh, isFalse);
      n.update(mobile: true, saveData: true);
      expect(n.preferHigh, isFalse);
      final restored = NetworkOptions(store);
      expect(restored.saver, isTrue);
      restored.update(saveData: false);
      await restored.networkChanged([ConnectivityResult.mobile]);
      expect(restored.preferHigh, isTrue);
      await restored.networkChanged([ConnectivityResult.none]);
      expect(restored.preferHigh, isFalse);
    },
  );

  test('select only compatible streams', () {
    PlaybackFile file(String group, int rate) => PlaybackFile(
      fileIdHex: 'ab',
      format: 10,
      bitrate: rate,
      formatKey: group,
    );
    final media = TrackPlaybackMedia(
      name: 'track',
      durationMs: 1000,
      mp4Files: [
        file('file_ids_mp4', 96000),
        file('file_ids_mp4', 128000),
        file('file_ids_mp4_cbcs', 256000),
        file('file_ids_mp4_cbcs', 320000),
      ],
    );
    expect(media.selectForFree()!.bitrate, 96000);
    expect(media.selectForFree(preferHigh: true)!.bitrate, 128000);
    expect(media.selectCbcsForFairPlay(preferHigh: true)!.bitrate, 320000);
  });

  test('reject credentials, duplicate, malformed and unsupported proxies', () {
    final n = NetworkOptions(store);
    expect(n.add('http://a.test:80'), isTrue);
    for (final value in [
      'a.test:80',
      'a.test:0',
      'a.test:65536',
      'a.test:80;DIRECT',
      'user:pass@a.test:80',
      'socks5://a.test:80',
    ]) {
      expect(n.add(value), isFalse);
    }
    expect(NetworkOptions(store).profiles.single.toString(), 'a.test:80');
    n.remove(n.profiles.single);
    expect(NetworkOptions(store).profiles, isEmpty);
  });

  test(
    'only opt-in saved routes switch, never send credentials or replace direct mode',
    () async {
      var calls = 0;
      final n = NetworkOptions(
        store,
        measure: (p) async {
          calls++;
          if (p?.port == 81) throw TimeoutException('test');
          return Duration(milliseconds: p?.port == 82 ? 30 : 90);
        },
      );
      for (final port in [80, 81, 82]) {
        n.add('a.test:$port');
      }
      var prefs = const AppPreferences(
        proxyMode: ProxyMode.manual,
        proxyHost: 'a.test',
        proxyPort: 80,
      );
      Future<void> change() => n.networkChanged(
        [ConnectivityResult.wifi],
        current: () => prefs,
        apply: (v) => prefs = v,
      );
      await change();
      expect(calls, 0);
      n.update(select: true);
      await change();
      expect(prefs.proxyPort, 82);
      expect(calls, 3);
      await store.setProxyPassword('secret');
      await change();
      expect(calls, 3);
      await store.setProxyPassword('');
      prefs = prefs.copyWith(proxyMode: ProxyMode.none);
      await change();
      expect(calls, 3);
    },
  );

  test(
    'late probes cannot switch networks and offline tests are skipped',
    () async {
      final pending = Completer<Duration>();
      var hits = 0;
      final n = NetworkOptions(
        store,
        measure: (_) {
          hits++;
          return pending.future;
        },
      );
      n.add('a.test:80');
      final best = n.fastest();
      await n.networkChanged([ConnectivityResult.none]);
      pending.complete(const Duration(milliseconds: 1));
      expect(await best, isNull);
      await n.testCurrent();
      expect(hits, 1);
      expect(n.results, isEmpty);
    },
  );

  test(
    'automatic diagnosis classifies failures without exposing raw errors',
    () async {
      final n = NetworkOptions(
        store,
        measure: (_) async => throw TimeoutException('sensitive'),
      );
      n.update(automatic: true);
      await n.networkChanged([ConnectivityResult.wifi]);
      expect(n.failure, ProbeFailure.timeout);
      expect(
        NetworkOptions.classify(const SocketException('DNS')),
        ProbeFailure.unreachable,
      );
      expect(
        NetworkOptions.classify(HandshakeException()),
        ProbeFailure.certificate,
      );
      expect(NetworkOptions.classify('HTTP 407'), ProbeFailure.authentication);
    },
  );

  testWidgets('Persian network controls on a narrow phone', (tester) async {
    tester.view.physicalSize = const Size(340, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final n = NetworkOptions(
      store,
      measure: (_) async => const Duration(milliseconds: 42),
    );
    final prefs = PreferencesProvider(store);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<PreferencesStore>.value(value: store),
          ChangeNotifierProvider.value(value: prefs),
          ChangeNotifierProvider.value(value: n),
          Provider<NetworkProxy?>.value(value: NetworkProxy()),
        ],
        child: const MaterialApp(
          locale: Locale('fa'),
          localizationsDelegates: AppLocale.delegates,
          supportedLocales: AppLocale.supportedLocales,
          home: Scaffold(body: SingleChildScrollView(child: NetworkSection())),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('وضعیت شبکه'), findsOneWidget);
    final saver = find.text('کاهش مصرف اینترنت');
    await tester.ensureVisible(saver);
    await tester.pumpAndSettle();
    await tester.tap(saver);
    await tester.pumpAndSettle();
    expect(n.saver, isTrue);
    expect(find.text('بالاترین کیفیت موجود'), findsNothing);
    n.add('a.test:8080');
    await tester.pumpAndSettle();
    final best = find.text('آزمایش و انتخاب سریع‌ترین پراکسی');
    await tester.ensureVisible(best);
    await tester.pumpAndSettle();
    await tester.tap(best);
    await tester.pumpAndSettle();
    expect(prefs.prefs.proxyHost, 'a.test');
    expect(n.latency?.inMilliseconds, 42);
    expect(tester.takeException(), isNull);
  });
}
