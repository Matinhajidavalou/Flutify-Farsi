import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../../models/lyrics.dart';
import '../../../models/lyrics_query.dart';
import '../../../models/track.dart';
import '../../../providers/spotify_provider.dart';

class LyricStory extends StatefulWidget {
  final SpotifyTrack track;
  const LyricStory({super.key, required this.track});
  @override
  State<LyricStory> createState() => _LyricStoryState();
}

class _LyricStoryState extends State<LyricStory> {
  late final Future<SpotifyLyrics> lyrics = context
      .read<SpotifyProvider>()
      .fetchLyrics(LyricsQuery.fromTrack(widget.track));
  final selected = <int>{};
  final boundary = GlobalKey();
  bool busy = false;
  int color = 0;
  static const colors = [
    Color(0xff0c7356),
    Color(0xff6340aa),
    Color(0xffad4432),
  ];

  Future<void> share() async {
    if (busy || selected.isEmpty) return;
    setState(() => busy = true);
    try {
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
      final box =
          boundary.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await box.toImage(pixelRatio: 3);
      try {
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final dir = Directory(
          '${(await getTemporaryDirectory()).path}/lyric-cards',
        );
        await dir.create(recursive: true);
        await for (final file in dir.list()) {
          if (file is File &&
              DateTime.now().difference(await file.lastModified()).inHours >=
                  24) {
            await file.delete();
          }
        }
        final file = File(
          '${dir.path}/story-${DateTime.now().microsecondsSinceEpoch}.png',
        );
        await file.writeAsBytes(bytes!.buffer.asUint8List(), flush: true);
        if (mounted) {
          await const MethodChannel(
            'flutify/story',
          ).invokeMethod<void>('share', file.path);
        }
      } finally {
        image.dispose();
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.storyError)));
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.lyricStory),
        actions: [
          IconButton(
            tooltip: l.storyColor,
            icon: const Icon(Icons.palette_outlined),
            onPressed: busy
                ? null
                : () => setState(() => color = (color + 1) % colors.length),
          ),
          IconButton(
            tooltip: l.commonShare,
            icon: const Icon(Icons.ios_share),
            onPressed: busy || selected.isEmpty ? null : share,
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<SpotifyLyrics>(
          future: lyrics,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final lines =
                snapshot.data?.lines
                    .map((line) => line.words.trim())
                    .where((line) => line.isNotEmpty && line != '♪')
                    .toList() ??
                [];
            if (lines.isEmpty) {
              return Center(child: Text(l.lyricsUnavailableTitle));
            }
            final text = (selected.toList()..sort())
                .map((i) => lines[i])
                .join('\n');
            final preview = FittedBox(
              fit: BoxFit.contain,
              child: RepaintBoundary(
                key: boundary,
                child: StoryCard(
                  track: widget.track,
                  text: text.isEmpty ? l.storyHint : text,
                  color: colors[color],
                ),
              ),
            );
            final list = ListView.builder(
              itemCount: lines.length,
              itemBuilder: (_, i) => CheckboxListTile(
                value: selected.contains(i),
                title: Text(lines[i]),
                onChanged:
                    busy || (!selected.contains(i) && selected.length >= 4)
                    ? null
                    : (v) => setState(() {
                        if (v == true) {
                          selected.add(i);
                        } else {
                          selected.remove(i);
                        }
                      }),
              ),
            );
            return LayoutBuilder(
              builder: (_, box) => Flex(
                direction: box.maxWidth > box.maxHeight
                    ? Axis.horizontal
                    : Axis.vertical,
                children: [
                  Expanded(
                    flex: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: preview,
                    ),
                  ),
                  Expanded(flex: 6, child: list),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class StoryCard extends StatelessWidget {
  final SpotifyTrack track;
  final String text;
  final Color color;
  const StoryCard({
    super.key,
    required this.track,
    required this.text,
    required this.color,
  });
  @override
  Widget build(BuildContext context) => MediaQuery.withNoTextScaling(
    child: Container(
      width: 360,
      height: 640,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 64),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, const Color(0xff10111c)],
          stops: const [0, .9],
        ),
      ),
      child: DefaultTextStyle(
        style: const TextStyle(
          fontFamily: 'Ravi',
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/brand/farsi/on_dark.png',
              width: 126,
              height: 39,
              cacheWidth: 378,
              fit: BoxFit.contain,
            ),
            const Spacer(),
            const Icon(
              Icons.format_quote_rounded,
              size: 42,
              color: Colors.white60,
            ),
            SizedBox(
              height: 240,
              width: 304,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: SizedBox(
                  width: 304,
                  child: Text(
                    text,
                    style: const TextStyle(fontSize: 27, height: 1.55),
                  ),
                ),
              ),
            ),
            const Spacer(),
            const Divider(color: Colors.white38),
            Text(
              track.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 20),
            ),
            Text(
              track.artistNames,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, color: Colors.white70),
            ),
          ],
        ),
      ),
    ),
  );
}
