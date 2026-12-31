import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../../models/home_feed.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/spotify_provider.dart';
import '../../../services/spotify_api_service.dart';
import '../../../services/storage/preferences_store.dart';
import '../../../theme/flutify_tokens.dart';
import '../../navigation/app_routes.dart';
import '../../shell/shell_breakpoints.dart';
import '../../widgets/content_bottom_spacer.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/hyper_surface.dart';
import '../../widgets/toast/app_toast.dart';
import '../../widgets/user_avatar.dart';
import '../auth/login_screen.dart';
import '../search/song_finder_sheet.dart';
import 'home_layout.dart';
import 'widgets/home_chip_bar.dart';
import 'widgets/home_feed_grid.dart';
import 'widgets/home_shelf.dart';
import 'widgets/home_shortcuts_grid.dart';
import 'widgets/home_skeleton.dart';
import 'widgets/home_top_gradient.dart';

/// Home: the same home query as the official Spotify client, restoring the
/// sections as they are.
///
/// Top to bottom:
/// 1. Filter chips (pinned; on phones with an avatar on the left that opens
///    Settings when tapped);
/// 2. Shortcut grid (up to 8);
/// 3. Sections: regular shelves / recently played / recommendation feed grid
///    (in the server's order).
///
/// Only subscribes to home data and loading state; playback state is always
/// accessed via read, so home does not rebuild during playback.
class HomeScreen extends StatefulWidget {
  final VoidCallback onOpenSettings;

  const HomeScreen({super.key, required this.onOpenSettings});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// Dominant cover color while hovering a shortcut: only drives the top
  /// gradient (a ValueListenable avoids rebuilding the whole page).
  final ValueNotifier<Color?> _hoverTint = ValueNotifier(null);

  /// Opacity during the first 36 logical pixels of vertical scrolling.
  final ValueNotifier<double> _statusOpacity = ValueNotifier(0);

  @override
  void dispose() {
    _hoverTint.dispose();
    _statusOpacity.dispose();
    super.dispose();
  }

  void _setHoverTint(Color? color) {
    if (_hoverTint.value != color) _hoverTint.value = color;
  }

  Future<void> _refresh() async {
    if (!context.read<SpotifyApiService>().isConfigured) return;
    final provider = context.read<SpotifyProvider>();
    await provider.refreshHome();
    if (!mounted || provider.homeError == null || provider.isLoadingFeed) {
      return;
    }
    AppToast.show(
      context,
      context.l10n.homeRefreshFailed,
      tone: ToastTone.error,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final desktop = ShellBreakpoints.isDesktop(
      MediaQuery.sizeOf(context).width,
    );
    final home = context.select<SpotifyProvider, HomeFeed>((s) => s.home);
    final facet = context.select<SpotifyProvider, String>((s) => s.homeFacet);
    final loading = context.select<SpotifyProvider, bool>(
      (s) => s.isLoadingFeed,
    );
    final provider = context.read<SpotifyProvider>();
    final statusBar = MediaQuery.paddingOf(context).top;
    // Soft glass: the list runs on behind the status bar and fades out there;
    // other materials end it below the status bar
    final underStatusBar = !desktop && context.tokens.hyperMaterial;

    return Scaffold(
      body: Stack(
        children: [
          // Top gradient (official desktop effect): takes its color from the
          // hovered shortcut's cover and stays fixed at the top without
          // scrolling
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: HomeTopGradient.extent,
            child: HomeTopGradient(tint: _hoverTint),
          ),
          SafeArea(
            top: !underStatusBar,
            bottom: false,
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (!desktop &&
                    notification.depth == 0 &&
                    notification.metrics.axis == Axis.vertical) {
                  // Once the bar is opaque, scrolling farther changes nothing.
                  _statusOpacity.value = (notification.metrics.pixels / 36.0)
                      .clamp(0.0, 1.0);
                }
                return false;
              },
              child: RefreshIndicator(
                onRefresh: _refresh,
                edgeOffset: underStatusBar ? statusBar : 0,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    if (underStatusBar)
                      SliverToBoxAdapter(child: SizedBox(height: statusBar)),
                    HomeChipBar(
                      chips: home.chips,
                      selected: facet,
                      onSelected: provider.selectHomeFacet,
                      pinned: false,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (!home.isEmpty && !loading)
                            IconButton(
                              tooltip: context.l10n.editHome,
                              icon: const Icon(Icons.tune_rounded, size: 21),
                              visualDensity: VisualDensity.compact,
                              onPressed: () async {
                                final store = context.read<PreferencesStore>();
                                final entries = homeEntries(home);
                                final layout = HomeLayout.read(
                                  store.homeLayout(facet),
                                  entries.keys,
                                );
                                final value =
                                    await Navigator.of(
                                      context,
                                      rootNavigator: true,
                                    ).push<String>(
                                      MaterialPageRoute(
                                        builder: (_) => HomeEditor(
                                          entries: entries,
                                          layout: layout,
                                        ),
                                      ),
                                    );
                                if (value == null) return;
                                await store.setHomeLayout(facet, value);
                                if (mounted) setState(() {});
                              },
                            ),
                          IconButton(
                            tooltip: context.l10n.homeRefresh,
                            onPressed:
                                loading ||
                                    !context
                                        .read<SpotifyApiService>()
                                        .isConfigured
                                ? null
                                : _refresh,
                            icon: const Icon(Icons.refresh_rounded),
                            iconSize: 20,
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                      leading: desktop
                          ? null
                          : Semantics(
                              button: true,
                              label: context.l10n.commonSettings,
                              child: MouseRegion(
                                cursor: SystemMouseCursors.click,
                                child: GestureDetector(
                                  onTap: widget.onOpenSettings,
                                  child: const UserAvatar(size: 36),
                                ),
                              ),
                            ),
                    ),
                    const SliverToBoxAdapter(child: _HomeSongFinder()),
                    ..._content(
                      context,
                      home: home,
                      facet: facet,
                      loading: loading,
                      desktop: desktop,
                    ),
                    const ContentBottomSpacer(),
                  ],
                ),
              ),
            ),
          ),
          // Mobile status bar takes over naturally (fully clear with no cut
          // when unscrolled at the top, smoothly fading in when scrolling
          // up)
          if (!desktop)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: underStatusBar ? statusBar : statusBar + 20,
              child: ValueListenableBuilder<double>(
                valueListenable: _statusOpacity,
                builder: (context, t, _) {
                  if (t <= 0.001) return const SizedBox.shrink();
                  return IgnorePointer(
                    child: underStatusBar
                        ? HyperAppBarBackground(
                            tintColor: theme.scaffoldBackgroundColor,
                            opacity: t,
                          )
                        : Opacity(
                            opacity: t,
                            child: _StatusBarTint(
                              color: theme.scaffoldBackgroundColor,
                            ),
                          ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _content(
    BuildContext context, {
    required HomeFeed home,
    required String facet,
    required bool loading,
    required bool desktop,
  }) {
    final l10n = context.l10n;

    if (!context.read<SpotifyApiService>().isConfigured) {
      return [
        SliverToBoxAdapter(
          child: EmptyState(
            icon: Icons.lock_outline_rounded,
            title: l10n.detailSignInRequired,
            actionLabel: l10n.shellSignIn,
            onAction: () => LoginScreen.open(context),
          ),
        ),
      ];
    }
    if (home.isEmpty && loading) {
      return [SliverToBoxAdapter(child: HomeSkeleton(desktop: desktop))];
    }
    // When the refresh credential is revoked every request fails, so prompt
    // to sign in again instead of "check the network"
    if (home.isEmpty &&
        context.select<AuthProvider, bool>((a) => a.sessionExpired)) {
      return [
        SliverToBoxAdapter(
          child: EmptyState(
            icon: Icons.lock_clock_outlined,
            title: l10n.authSessionExpiredTitle,
            message: l10n.authSessionExpiredMessage,
            actionLabel: l10n.authSignInAgain,
            onAction: () => LoginScreen.signInAgain(context),
          ),
        ),
      ];
    }
    if (home.isEmpty) {
      final failed = context.read<SpotifyProvider>().homeError != null;
      return [
        SliverToBoxAdapter(
          child: EmptyState(
            icon: failed
                ? Icons.wifi_off_rounded
                : Icons.library_music_outlined,
            title: failed ? l10n.homeLoadFailedTitle : l10n.homeEmptyTitle,
            message: failed
                ? l10n.homeLoadFailedMessage
                : l10n.homeEmptyMessage,
            actionLabel: l10n.commonRetry,
            onAction: _refresh,
          ),
        ),
      ];
    }

    // While switching filter chips, the old content is translucent to show
    // it is refreshing
    return [
      for (final sliver in _sections(
        context,
        home,
        facet: facet,
        desktop: desktop,
      ))
        SliverAnimatedOpacity(
          opacity: loading ? 0.5 : 1,
          duration: const Duration(milliseconds: 200),
          sliver: sliver,
        ),
    ];
  }

  /// Section -> sliver: consecutive shelves merge into one lazy list (of 30+
  /// sections only the visible few are built); the recommendation feed gets
  /// its own grid.
  List<Widget> _sections(
    BuildContext context,
    HomeFeed home, {
    required String facet,
    required bool desktop,
  }) {
    final slivers = <Widget>[];
    final entries = homeEntries(home);
    final layout = HomeLayout.read(
      context.read<PreferencesStore?>()?.homeLayout(facet) ?? '{}',
      entries.keys,
    );
    var shelves = <HomeSection>[];

    void flushShelves() {
      if (shelves.isEmpty) return;
      final batch = shelves;
      slivers.add(
        SliverList.builder(
          itemCount: batch.length,
          itemBuilder: (context, index) => HomeShelf(
            section: batch[index],
            desktop: desktop,
            onShowAll: () =>
                AppRoutes.openHomeSection(context, batch[index], facet: facet),
          ),
        ),
      );
      shelves = [];
    }

    for (final id in layout.order) {
      if (layout.hidden.contains(id)) continue;
      final section = entries[id];
      if (section == null) {
        flushShelves();
        slivers.add(
          HomeShortcutsGrid(
            items: home.shortcuts,
            desktop: desktop,
            onHoverTint: _setHoverTint,
          ),
        );
        continue;
      }
      if (section.kind == HomeSectionKind.feed) {
        flushShelves();
        slivers.add(HomeFeedGrid(section: section, desktop: desktop));
      } else {
        shelves.add(section);
      }
    }
    flushShelves();
    return slivers;
  }
}

/// A static tint avoids filtering moving artwork in eight separate bands.
class _StatusBarTint extends StatelessWidget {
  final Color color;

  const _StatusBarTint({required this.color});

  @override
  Widget build(BuildContext context) {
    if (HyperBlendSurface.solidOnly(context)) return ColoredBox(color: color);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color,
            color.withValues(alpha: .94),
            color.withValues(alpha: .55),
            color.withValues(alpha: 0),
          ],
          stops: const [0, .48, .72, 1],
        ),
      ),
    );
  }
}

class _HomeSongFinder extends StatelessWidget {
  const _HomeSongFinder();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Material(
        color: Color.alphaBlend(
          colors.primary.withValues(alpha: .10),
          colors.surface,
        ),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => openSongFinder(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.lyrics_outlined, color: colors.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.finderTitle,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        context.l10n.finderHomeHint,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
