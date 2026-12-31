import 'package:flutify_app/core/utils/artwork_palette.dart';
import 'package:flutify_app/main.dart';
import 'package:flutify_app/models/home_feed.dart';
import 'package:flutify_app/services/eme/eme_player.dart';
import 'package:flutify_app/services/storage_service.dart';
import 'package:flutify_app/ui/screens/home/home_screen.dart';
import 'package:flutify_app/ui/screens/home/widgets/home_shortcuts_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fakes/controlled_home_api.dart';
import '../fakes/fake_audio_player_service.dart';
import '../fakes/fake_track_audio_source.dart';
import '../fixtures/sample_home.dart';

void main() {
  testWidgets('home editor hides shortcuts, remembers and resets', (
    tester,
  ) async {
    await pumpHome(tester, 360, SampleHome.feed);
    Future<void> tap(Finder target) async {
      await tester.tap(target);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pump();
    }

    final edit = find.descendant(
      of: find.byType(HomeScreen),
      matching: find.byIcon(Icons.tune_rounded),
    );
    expect(find.byType(HomeShortcutsGrid), findsOneWidget);
    await tap(edit);
    await tap(find.byType(Switch).first);
    await tap(find.byIcon(Icons.check_rounded).first);
    expect(find.byType(HomeShortcutsGrid), findsNothing);
    await tap(edit);
    expect(tester.widget<Switch>(find.byType(Switch).first).value, isFalse);
    await tap(find.byIcon(Icons.restore_rounded));
    expect(find.byType(HomeShortcutsGrid), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('home opens lyric finder without loading feed content', (
    tester,
  ) async {
    await pumpHome(tester, 360, HomeFeed.empty);
    final entry = find.descendant(
      of: find.byType(HomeScreen),
      matching: find.byIcon(Icons.lyrics_outlined),
    );
    expect(entry.hitTestable(), findsOneWidget);
    await tester.tap(entry);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(TextField), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 11));
  });

  for (final width in [390.0, 1280.0]) {
    testWidgets('home refresh button works at width $width', (tester) async {
      final api = await pumpHome(tester, width, SampleHome.feed);
      await tester.tap(find.byTooltip('刷新首页'));
      await tester.pump();
      expect(api.requests, hasLength(2));
      expect(
        tester
            .widget<IconButton>(
              find.widgetWithIcon(IconButton, Icons.refresh_rounded),
            )
            .onPressed,
        isNull,
      );
      api.requests.last.result.completeError(StateError('offline'));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('刷新失败，请检查网络后重试。'), findsOneWidget);
      expect(find.text('已点赞的歌曲'), findsWidgets);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 11));
    });
  }

  testWidgets('pull to refresh works with an empty short feed', (tester) async {
    final api = await pumpHome(tester, 390, HomeFeed.empty);
    final scroll = find.descendant(
      of: find.byType(HomeScreen),
      matching: find.byType(CustomScrollView),
    );
    await tester.drag(scroll, const Offset(0, 400));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(api.requests, hasLength(2));
    api.requests.last.result.complete(SampleHome.feed);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('已点赞的歌曲'), findsWidgets);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 11));
  });
}

Future<ControlledHomeApi> pumpHome(
  WidgetTester tester,
  double width,
  HomeFeed feed,
) async {
  ArtworkPalette.enabled = false;
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, 900);
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final storage = await StorageService.init();
  final api = ControlledHomeApi(storage.auth);
  await tester.pumpWidget(
    FlutifyApp(
      storageService: storage,
      audioEngine: FakeAudioPlayerService(),
      emePlayer: EmePlayer(),
      spotifyApiService: api,
      trackAudioLoader: FakeTrackAudioSource(),
    ),
  );
  api.requests.single.result.complete(feed);
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  return api;
}
