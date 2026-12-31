import 'package:flutify_app/models/home_feed.dart';
import 'package:flutify_app/models/track.dart';
import 'package:flutify_app/ui/screens/home/home_layout.dart';
import 'package:flutify_app/ui/screens/player/lyric_story.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('home layout preserves duplicates and appends new shelves', () {
    const shelf = HomeSection(
      uri: 'abc',
      kind: HomeSectionKind.shelf,
      title: 'Test',
      items: [],
    );
    final entries = homeEntries(const HomeFeed(sections: [shelf, shelf]));
    expect(entries.keys, ['abc', 'abc#1']);
    final saved = HomeLayout(['abc#1', 'abc'], {'abc'}).encode();
    final restored = HomeLayout.read(saved, [...entries.keys, 'added']);
    expect(restored.order, ['abc#1', 'abc', 'added']);
    expect(restored.hidden, {'abc'});
    expect(HomeLayout.read('{}', entries.keys).order, entries.keys);
  });
  testWidgets('story keeps 9:16 dimensions with large text and RTL', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(2)),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: FittedBox(
                child: StoryCard(
                  track: const SpotifyTrack(
                    id: 'id',
                    name: 'آزمایش',
                    durationMs: 1000,
                  ),
                  text: List.filled(
                    4,
                    'نمونه متن آزمایشی کارت اشتراک‌گذاری برای بررسی اندازه',
                  ).join('\n'),
                  color: Colors.green,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    expect(tester.getSize(find.byType(StoryCard)), const Size(360, 640));
    expect(tester.takeException(), isNull);
  });
}
