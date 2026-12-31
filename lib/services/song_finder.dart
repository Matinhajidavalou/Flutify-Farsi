import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;

import '../models/track.dart';
import 'lyrics/smart_lyrics_cache.dart';

typedef SongMatch = ({SpotifyTrack track, bool lyricMatch});

final _marks = RegExp(r'[\u064B-\u065F\u0670\u0640]');
final _separators = RegExp(r'[^\p{L}\p{N}]+', unicode: true);

String normalizeLyricQuery(String input) => input
    .toLowerCase()
    .replaceAll('ي', 'ی')
    .replaceAll('ى', 'ی')
    .replaceAll('ك', 'ک')
    .replaceAll(RegExp('[أإآ]'), 'ا')
    .replaceAll('ؤ', 'و')
    .replaceAll('ئ', 'ی')
    .replaceAll(_marks, '')
    .replaceAll(_separators, ' ')
    .trim();

/// Minimum edit distance to any substring. A free prefix and suffix let an
/// imperfect phrase occur anywhere, including across two lyric lines.
double lyricScore(String query, String lyrics) {
  final needle = normalizeLyricQuery(query).replaceAll(' ', '');
  if (needle.length < 3) return 0;
  final text = normalizeLyricQuery(lyrics).replaceAll(' ', '');
  if (text.contains(needle)) return 1;
  if (needle.length < 5 || text.isEmpty) return 0;
  final n = needle.length;
  final allowed = (n * .29).floor();
  if (text.length + allowed < n) return 0;
  // An edit can break at most two adjacent pairs. Avoid running the full
  // distance calculation when the phrase has too little in common.
  final pairs = <String>{
    for (var i = 1; i < n; i++) needle.substring(i - 1, i + 1),
  };
  if (pairs.where(text.contains).length < pairs.length - 2 * allowed) return 0;
  var prev = List<int>.generate(n + 1, (i) => i);
  var curr = List<int>.filled(n + 1, 0);
  var best = n;
  for (var i = 0; i < text.length; i++) {
    final code = text.codeUnitAt(i);
    for (var j = 1; j <= n; j++) {
      curr[j] = math.min(
        prev[j - 1] + (code == needle.codeUnitAt(j - 1) ? 0 : 1),
        1 + math.min(prev[j], curr[j - 1]),
      );
    }
    best = math.min(best, curr[n]);
    final old = prev;
    prev = curr;
    curr = old;
  }
  return best <= allowed ? 1 - best / n : 0;
}

/// Read a bounded snapshot off the UI isolate. Searching must not count as
/// playing a track, extend cache lifetimes or trigger lyric downloads.
Future<List<String>> recentLyricMatches(
  String query,
  Map<String, String> memory,
  Map<String, String> files,
) => Isolate.run(() {
  final scores = <String, double>{};
  void check(String id, String text) {
    final score = lyricScore(
      query,
      text.length > 16000 ? text.substring(0, 16000) : text,
    );
    if (score > 0) scores[id] = score;
  }

  memory.forEach(check);
  for (final entry in files.entries) {
    try {
      final file = File(entry.value);
      if (file.lengthSync() > 512 * 1024) continue;
      final json = jsonDecode(file.readAsStringSync());
      if (json['schemaVersion'] != SmartLyricsCache.schemaVersion ||
          json['trackId'] != entry.key) {
        continue;
      }
      final lines = json['lyrics']['lines'] as List;
      check(entry.key, lines.map((l) => l['words']).join(' '));
    } on Exception {
      // A concurrently cleared or unreadable entry can be skipped.
      continue;
    } on TypeError {
      continue;
    }
  }
  final ranked = scores.keys.toList()
    ..sort((a, b) => scores[b]!.compareTo(scores[a]!));
  return ranked.take(4).toList();
});
