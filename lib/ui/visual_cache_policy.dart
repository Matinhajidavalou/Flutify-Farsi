import 'package:flutter/widgets.dart';

import 'widgets/liquid_artwork_painter.dart';
import 'widgets/lyrics_particles/glyph_points.dart';

/// Limits retained decoded images, independently of live images and audio.
class VisualCachePolicy with WidgetsBindingObserver {
  VisualCachePolicy(this.cache, {required this.mobile}) {
    cache.maximumSize = 400;
    cache.maximumSizeBytes = _foreground;
  }

  static VisualCachePolicy? active;
  bool _lite = false;
  bool _paused = false;
  set liteMode(bool enabled) {
    if (_lite == enabled) return;
    _lite = enabled;
    cache.maximumSize = enabled ? 180 : 400;
    cache.maximumSizeBytes = _paused ? _background : _foreground;
    if (enabled) _releaseEffects();
  }

  final ImageCache cache;
  final bool mobile;
  int get _foreground =>
      (_lite
          ? 24
          : mobile
          ? 48
          : 64) <<
      20;
  static const _background = 16 << 20;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mobile) return;
    if (state == AppLifecycleState.paused) {
      _paused = true;
      cache.maximumSizeBytes = _background;
      _releaseEffects();
    } else if (state == AppLifecycleState.resumed) {
      _paused = false;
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
