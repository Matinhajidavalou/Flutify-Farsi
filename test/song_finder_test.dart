import 'dart:io';

import 'package:flutify_app/models/lyrics.dart';
import 'package:flutify_app/models/lyrics_query.dart';
import 'package:flutify_app/services/lyrics/smart_lyrics_cache.dart';
import 'package:flutify_app/services/song_finder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Persian glyphs, marks, punctuation, half-spaces and line breaks', () {
    expect(lyricScore('كتاب‌ های من', 'این کِتابهای،\nمن است'), 1);
    expect(lyricScore('يك نمونه', 'یِک نمونه'), 1);
    expect(lyricScore('   ... ', 'متن دیگر'), 0);
    expect(lyricScore('سفر', 'سحر'), 0);
  });
  test('rank exact, typo, omitted word and unrelated fragments', () {
    const line = 'یک مداد آبی روی میز چوبی کنار دفتر است';
    final exact = lyricScore('مداد آبی روی میز چوبی', line);
    final typo = lyricScore('مداد آبی روی میز چوبب', line);
    final missing = lyricScore('مداد آبی میز چوبی', line);
    expect(exact, greaterThan(typo));
    expect(typo, greaterThan(missing));
    expect(missing, greaterThan(0));
    expect(lyricScore('پیشنهادهای تازه', line), 0);
    expect(
      lyricScore('Oragne notebook', 'this ORANGE notebook is here'),
      greaterThan(0),
    );
  });
  test(
    'rank persisted and memory matches together without touching cache',
    () async {
      final dir = await Directory.systemTemp.createTemp('finder-');
      addTearDown(() => dir.delete(recursive: true));
      final cache = SmartLyricsCache(dir);
      await cache.write(
        const LyricsQuery(trackId: 'saved', title: 'Sample'),
        const SpotifyLyrics(
          lines: [LyricLine(startTimeMs: 0, words: 'یک مداد آبی روی میز چوبی')],
        ),
        configSignature: 'test',
      );
      final before = cache.entrySync('saved')!.lastPlayedAtMs;
      final ids = await recentLyricMatches(
        'مداد آبی روی میز چوبی',
        {'near': 'مداد آبی میز چوبی', 'other': 'عبارت دیگر'},
        {
          'saved': dir.uri
              .resolve(SmartLyricsCache.resolvedFileName('saved'))
              .toFilePath(),
          'deleted': 'missing.json',
        },
      );
      expect(ids, ['saved', 'near']);
      expect(cache.entrySync('saved')!.lastPlayedAtMs, before);
      await cache.flush();
    },
  );
}
