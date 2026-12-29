import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../l10n/l10n.dart';
import '../../../../models/proxy_mode.dart';
import '../../../../providers/preferences_provider.dart';
import '../../../../services/network/network_options.dart';
import '../../../../services/network/proxy_endpoint.dart';
import 'settings_menu_field.dart';
import 'settings_section.dart';

String networkError(AppLocalizations t, ProbeFailure reason) =>
    switch (reason) {
      ProbeFailure.timeout => t.networkTimeout,
      ProbeFailure.certificate => t.networkCertificate,
      ProbeFailure.authentication => t.networkAuthentication,
      ProbeFailure.unreachable => t.networkUnreachable,
      ProbeFailure.service => t.networkService,
    };

class NetworkControls extends StatefulWidget {
  const NetworkControls({super.key});
  @override
  State<NetworkControls> createState() => _NetworkControlsState();
}

class _NetworkControlsState extends State<NetworkControls> {
  final address = TextEditingController();
  bool invalid = false;

  @override
  void dispose() {
    address.dispose();
    super.dispose();
  }

  bool get blocked => context.read<NetworkOptions>().blocked(
    context.read<PreferencesProvider>().prefs,
  );

  Future<void> use(NetworkOptions options, [ProxyEndpoint? endpoint]) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await Future<void>.delayed(Duration.zero);
    if (!mounted || blocked) return;
    final provider = context.read<PreferencesProvider>();
    final initial = provider.prefs;
    final choice = endpoint ?? await options.fastest();
    if (!mounted ||
        choice == null ||
        blocked ||
        initial != provider.prefs ||
        !options.profiles.contains(choice)) {
      return;
    }
    provider.update(
      initial.copyWith(
        proxyMode: ProxyMode.manual,
        proxyHost: choice.host,
        proxyPort: choice.port,
      ),
    );
    await options.testCurrent();
  }

  @override
  Widget build(BuildContext context) {
    final n = context.watch<NetworkOptions>();
    final prefs = context.watch<PreferencesProvider>().prefs;
    final t = context.l10n;
    final busy = n.testing || n.comparing;
    final state = switch (n.link) {
      LinkType.wifi => t.networkWifi,
      LinkType.mobile => t.networkMobile,
      LinkType.unknown => t.networkUnknown,
      LinkType.offline => t.networkOffline,
      LinkType.other => t.networkOther,
    };
    Widget quality(String title, bool high, ValueChanged<bool> change) =>
        SettingsTile(
          title: title,
          below: SettingsMenuField<bool>(
            semanticLabel: title,
            value: high,
            options: [
              SettingsMenuOption(value: false, label: t.networkLow),
              SettingsMenuOption(value: true, label: t.networkHigh),
            ],
            onChanged: change,
          ),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsTile(
          title: t.networkStatus,
          subtitle: [
            state,
            if (n.testing) t.settingsProxyTesting,
            if (n.latency case final duration?)
              t.settingsProxyTestOk(duration.inMilliseconds),
            if (n.failure case final reason?) networkError(t, reason),
          ].join('\n'),
          leading: const Icon(Icons.network_check),
        ),
        SettingsSwitchTile(
          title: t.networkAuto,
          subtitle: t.networkAutoHint,
          value: n.autoTest,
          onChanged: (v) => n.update(automatic: v),
        ),
        SettingsSwitchTile(
          title: t.networkSaver,
          subtitle: t.networkSaverHint,
          value: n.saver,
          onChanged: (v) => n.update(saveData: v),
        ),
        if (!n.saver) ...[
          SettingsTile(title: t.networkQuality),
          quality(t.networkWifi, n.wifiHigh, (v) => n.update(wifi: v)),
          quality(t.networkMobile, n.mobileHigh, (v) => n.update(mobile: v)),
        ],
        SettingsTile(
          title: t.networkProfiles,
          subtitle: blocked ? t.networkBlocked : t.networkHint,
          below: TextField(
            controller: address,
            enabled: !busy && n.profiles.length < NetworkOptions.maxProfiles,
            textDirection: TextDirection.ltr,
            autocorrect: false,
            decoration: InputDecoration(
              hintText: '127.0.0.1:8080',
              errorText: invalid ? t.networkInvalid : null,
              suffixIcon: IconButton(
                tooltip: t.homeWidgetAdd,
                icon: const Icon(Icons.add_circle_outline),
                onPressed: busy
                    ? null
                    : () {
                        final added = n.add(address.text);
                        if (added) address.clear();
                        setState(() => invalid = !added);
                      },
              ),
            ),
          ),
        ),
        if (n.autoSelect || n.canCompareAutomatically(prefs))
          SettingsSwitchTile(
            title: t.networkUse,
            value: n.autoSelect,
            onChanged: (v) => n.update(select: v),
          ),
        for (final endpoint in n.profiles)
          SettingsTile(
            title: endpoint.toString(),
            subtitle: n.results.containsKey(endpoint)
                ? n.results[endpoint] == null
                      ? t.networkFailed
                      : t.settingsProxyTestOk(
                          n.results[endpoint]!.inMilliseconds,
                        )
                : null,
            leading: Icon(
              prefs.proxyMode == ProxyMode.manual &&
                      prefs.proxyHost == endpoint.host &&
                      prefs.proxyPort == endpoint.port
                  ? Icons.check_circle
                  : Icons.dns_outlined,
            ),
            onTap: busy || blocked ? null : () => use(n, endpoint),
            trailing: IconButton(
              tooltip: t.commonRemove,
              onPressed: busy ? null : () => n.remove(endpoint),
              icon: const Icon(Icons.delete_outline),
            ),
          ),
        if (n.profiles.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(12),
            child: OutlinedButton.icon(
              icon: const Icon(Icons.speed),
              onPressed: busy || blocked || n.link == LinkType.offline
                  ? null
                  : () => use(n),
              label: Text(n.comparing ? t.settingsProxyTesting : t.networkBest),
            ),
          ),
      ],
    );
  }
}
