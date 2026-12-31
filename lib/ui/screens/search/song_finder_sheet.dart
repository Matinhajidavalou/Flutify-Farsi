import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../../models/playback_context.dart';
import '../../../providers/playback_provider.dart';
import '../../../providers/spotify_provider.dart';
import '../../../services/song_finder.dart';
import '../../widgets/app_modal.dart';
import '../../widgets/cover_image.dart';
import '../../widgets/toast/app_toast.dart';

Future<void> openSongFinder(
  BuildContext context, {
  ValueChanged<String>? onUnavailable,
}) async {
  final match = await showAppBottomSheet<SongMatch>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => const SongFinderSheet(),
  );
  if (!context.mounted || match == null) return;
  final track = match.track;
  final playback = context.read<PlaybackProvider?>();
  if (track.isPlayable && playback != null) {
    await playback.playTrack(
      track,
      context: PlaybackContext.track(track.name, uri: track.uri),
    );
  } else if (onUnavailable != null) {
    onUnavailable('${track.name} ${track.artistNames}'.trim());
  } else {
    AppToast.show(context, context.l10n.playbackErrorUnavailable(track.name));
  }
}

class SongFinderSheet extends StatefulWidget {
  const SongFinderSheet({super.key});

  @override
  State<SongFinderSheet> createState() => _SongFinderSheetState();
}

class _SongFinderSheetState extends State<SongFinderSheet> {
  final query = TextEditingController();
  bool busy = false;
  String? message;
  List<SongMatch> results = const [];

  @override
  void dispose() {
    query.dispose();
    super.dispose();
  }

  bool get valid =>
      normalizeLyricQuery(query.text).replaceAll(' ', '').length >= 3;

  Future<void> _find() async {
    if (busy || !valid) return;
    final l = context.l10n;
    FocusScope.of(context).unfocus();
    setState(() {
      busy = true;
      results = const [];
      message = null;
    });
    try {
      results = await context.read<SpotifyProvider>().findByLyrics(query.text);
      if (results.isEmpty) message = l.finderEmpty;
    } catch (_) {
      message = l.finderError;
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          22 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.lyrics_outlined, color: theme.colorScheme.primary),
                const SizedBox(width: 10),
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
            Text(l.finderHint, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),
            TextField(
              autofocus: true,
              enabled: !busy,
              controller: query,
              maxLength: 96,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _find(),
              onChanged: (_) {
                if (results.isNotEmpty || message != null) {
                  setState(() {
                    results = const [];
                    message = null;
                  });
                }
              },
              decoration: InputDecoration(
                hintText: l.finderLyrics,
                suffixIcon: ValueListenableBuilder(
                  valueListenable: query,
                  builder: (_, value, _) => IconButton(
                    icon: const Icon(Icons.search_rounded),
                    tooltip: l.navSearch,
                    onPressed: busy || !valid ? null : _find,
                  ),
                ),
              ),
            ),
            if (busy) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 12),
              Text(l.finderBusy, textAlign: TextAlign.center),
            ],
            if (message != null) Text(message!, textAlign: TextAlign.center),
            for (final local in [true, false])
              if (results.any((item) => item.lyricMatch == local)) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    local ? l.finderHit : l.finderSuggest,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
                for (final match in results.where((r) => r.lyricMatch == local))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CoverImage(
                      url: match.track.coverUrl,
                      size: 44,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    title: Text(
                      match.track.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      match.track.artistNames,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Icon(
                      match.track.isPlayable
                          ? Icons.play_circle_fill_rounded
                          : Icons.search_rounded,
                    ),
                    onTap: () => Navigator.pop(context, match),
                  ),
              ],
          ],
        ),
      ),
    );
  }
}
