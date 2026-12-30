import 'package:flutter/widgets.dart';

import 'widgets/liquid_artwork_painter.dart';
import 'widgets/lyrics_particles/glyph_points.dart';

/// Limits retained decoded images, independently of live images and audio.
class VisualCachePolicy with WidgetsBindingObserver {
  VisualCachePolicy(this.cache, {required this.mobile}) {
    cache.maximumSize = 400;
    cache.maximumSizeBytes = _foreground;
  }

  final ImageCache cache;
  final bool mobile;
  int get _foreground => (mobile ? 48 : 64) << 20;
  static const _background = 16 << 20;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mobile) return;
    if (state == AppLifecycleState.paused) {
      cache.maximumSizeBytes = _background;
      _releaseEffects();
    } else if (state == AppLifecycleState.resumed) {
      cache.maximumSizeBytes = _foreground;
    }
  }

  @override
  void didHaveMemoryPressure() {
    // Flutter already clears its own ImageCache on memory pressure.
    _releaseEffects();
  }

  void _releaseEffects() {
    LiquidArtworkPainter.clearCache();
    GlyphPoints.clearCache();
  }
}
