import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../../providers/spotify_provider.dart';
import '../../../services/song_finder.dart';

class SongFinderSheet extends StatefulWidget {
  const SongFinderSheet({super.key});

  @override
  State<SongFinderSheet> createState() => _SongFinderSheetState();
}

class _SongFinderSheetState extends State<SongFinderSheet>
    with WidgetsBindingObserver {
  static const mic = MethodChannel('flutify/song_finder');
  final query = TextEditingController();
  final finder = SongFinder(http.Client());
  bool listening = false, busy = false;
  String? message;
  List<SongMatch> results = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused && listening) unawaited(_cancel());
  }

  Future<void> _cancel() async {
    if (!listening) return;
    listening = false;
    try {
      await mic.invokeMethod<void>('cancel');
    } on PlatformException {
      /* Activity stopped. */
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_cancel());
    finder.client.close();
    query.dispose();
    super.dispose();
  }

  Future<void> _find(bool audio) async {
    final text = query.text.trim();
    if (busy || (!audio && text.length < 3)) return;
    final l = context.l10n;
    FocusScope.of(context).unfocus();
    setState(() {
      busy = true;
      listening = false;
      results = const [];
      message = null;
    });
    try {
      final List<SongMatch> matches;
      if (audio) {
        await finder.checkReady();
        if (!mounted ||
            ModalRoute.of(context)?.isCurrent != true ||
            WidgetsBinding.instance.lifecycleState !=
                AppLifecycleState.resumed) {
          return;
        }
        setState(() => listening = true);
        final bytes = await mic.invokeMethod<Uint8List>('listen');
        if (!mounted ||
            !listening ||
            ModalRoute.of(context)?.isCurrent != true) {
          return;
        }
        if (bytes == null) throw PlatformException(code: 'microphone');
        setState(() => listening = false);
        matches = await finder.find(clip: bytes);
      } else {
        matches = await context.read<SpotifyProvider>().findByLyrics(text);
      }
      results = matches;
      if (matches.isEmpty) message = l.finderEmpty;
    } on PlatformException {
      message = l.finderMicError;
    } on FinderFailure catch (e) {
      message = switch (e) {
        FinderFailure.limited => l.finderLimit,
        FinderFailure.unavailable => l.finderOffline,
        FinderFailure.network => l.finderError,
      };
    } catch (_) {
      message = l.finderError;
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
          listening = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          22,
          0,
          22,
          22 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(l.finderTitle, style: theme.textTheme.titleLarge),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  tooltip: l.commonClose,
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),

            Text(l.finderPrivacy, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 18),
            if (Platform.isAndroid && finder.configured)
              FilledButton.icon(
                icon: Icon(
                  listening ? Icons.stop_rounded : Icons.graphic_eq_rounded,
                ),
                label: Text(listening ? l.commonCancel : l.finderListen),
                onPressed: listening
                    ? _cancel
                    : busy
                    ? null
                    : () => _find(true),
              ),
            const SizedBox(height: 12),
            TextField(
              enabled: !busy,
              controller: query,
              maxLength: 200,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _find(false),
              decoration: InputDecoration(
                hintText: l.finderLyrics,
                suffixIcon: ValueListenableBuilder(
                  valueListenable: query,
                  builder: (_, value, _) => IconButton(
                    icon: const Icon(Icons.search_rounded),
                    tooltip: l.navSearch,
                    onPressed: busy || value.text.trim().length < 3
                        ? null
                        : () => _find(false),
                  ),
                ),
              ),
            ),
            if (busy) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 12),
              Text(
                listening ? l.finderListening : l.finderBusy,
                textAlign: TextAlign.center,
              ),
            ],
            if (message != null) Text(message!, textAlign: TextAlign.center),
            for (final match in results)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  match.id == null
                      ? Icons.search_rounded
                      : Icons.play_circle_fill_rounded,
                ),
                title: Text(match.title),
                subtitle: Text(match.artist),
                onTap: () => Navigator.pop(context, match),
              ),
          ],
        ),
      ),
    );
  }
}
