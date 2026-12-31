import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutify_app/l10n/l10n.dart';
import 'package:flutify_app/models/home_feed.dart';
import 'package:flutify_app/ui/screens/home/widgets/home_feed_grid.dart';
import 'package:flutify_app/ui/screens/home/widgets/home_shortcuts_grid.dart';
import 'package:flutify_app/ui/widgets/cover_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('scroll reuses the grid but width and data changes update it', (
    tester,
  ) async {
    final scroll = ScrollController();
    addTearDown(scroll.dispose);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(380, 640);
    addTearDown(tester.view.reset);
    Future<void> show(String title) => tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: CustomScrollView(
            controller: scroll,
            slivers: [
              HomeShortcutsGrid(
                desktop: false,
                items: [
                  HomeItem(
                    kind: HomeItemKind.playlist,
                    uri: 'spotify:playlist:1',
                    title: title,
                  ),
                ],
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 1800)),
            ],
          ),
        ),
      ),
    );
    await show('First');
    SliverGrid grid() => tester.widget<SliverGrid>(find.byType(SliverGrid));
    final initial = grid();
    for (var i = 1; i <= 15; i++) {
      scroll.jumpTo(i.toDouble());
      await tester.pump();
      expect(grid(), same(initial));
    }
    tester.view.physicalSize = const Size(500, 640);
    await tester.pump();
    expect(grid(), isNot(same(initial)));
    await show('Second');
    expect(find.text('Second'), findsOneWidget);
    expect(find.text('First'), findsNothing);
  });

  testWidgets(
    'deep scrolling keeps visible feed cards and recycles distant ones',
    (tester) async {
      final scroll = ScrollController();
      addTearDown(scroll.dispose);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 740);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('fa'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: CustomScrollView(
              controller: scroll,
              slivers: [
                const SliverToBoxAdapter(child: SizedBox(height: 1200)),
                HomeFeedGrid(
                  desktop: false,
                  section: HomeSection(
                    kind: HomeSectionKind.feed,
                    uri: 'feed',
                    title: 'پیشنهادها',
                    items: List.generate(
                      200,
                      (i) => HomeItem(
                        kind: HomeItemKind.album,
                        uri: 'album:$i',
                        title: 'آلبوم $i',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      scroll.jumpTo(4200);
      await tester.pump();
      final covers = find.byType(CoverImage);
      expect(covers.evaluate().length, inInclusiveRange(2, 20));
      final visible = tester.widget<CoverImage>(covers.at(2));
      expect(visible.thumbnail, isTrue);
      for (var i = 1; i <= 30; i++) {
        scroll.jumpTo(4200 + i.toDouble());
        await tester.pump();
        expect(find.byWidget(visible), findsOneWidget);
      }
      scroll.jumpTo(12000);
      await tester.pump();
      expect(find.byWidget(visible), findsNothing);
      expect(covers.evaluate().length, inInclusiveRange(2, 20));
    },
  );

  testWidgets(
    'dense covers use display pixels while player covers keep full detail',
    (tester) async {
      tester.view.physicalSize = const Size(1170, 2400);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        const MaterialApp(
          home: Column(
            children: [
              CoverImage(
                url: 'https://example.invalid/1',
                size: 136,
                thumbnail: true,
              ),
              CoverImage(url: 'https://example.invalid/2', size: 250),
            ],
          ),
        ),
      );
      final images = tester
          .widgetList<CachedNetworkImage>(find.byType(CachedNetworkImage))
          .toList();
      expect(images.first.memCacheWidth, 448);
      expect(images.last.memCacheWidth, isNull);
    },
  );
}
