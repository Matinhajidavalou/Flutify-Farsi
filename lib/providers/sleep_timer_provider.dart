import 'dart:async';

import 'package:flutter/foundation.dart';

import 'playback_provider.dart';

/// Sleep timer presets (same as the official desktop client).
enum SleepTimerPreset {
  minutes5(Duration(minutes: 5)),
  minutes10(Duration(minutes: 10)),
  minutes15(Duration(minutes: 15)),
  minutes30(Duration(minutes: 30)),
  minutes45(Duration(minutes: 45)),
  hour1(Duration(hours: 1)),
  endOfTrack(null);

  /// Timer duration; null for [endOfTrack] (stop when the current track
  /// ends).
  final Duration? duration;

  const SleepTimerPreset(this.duration);
}

/// Sleep timer: pauses local playback when time is up. Not persisted;
/// closing the app cancels it.
///
/// - By duration: calls [PlaybackProvider.pause] when time is up; while
///   counting down, only the visible timer UI schedules minute updates.
/// - End of track: delegates to [PlaybackProvider.stopAfterCurrent]; the
///   player stops at the end of the track, and this class marks the timer as
///   finished once it sees that flag reset.
class SleepTimerProvider extends ChangeNotifier {
  final PlaybackProvider _playback;
  final DateTime Function() _now;

  SleepTimerPreset? _preset;
  DateTime? _deadline;
  Timer? _fire;
  Timer? _fade;
  bool _attenuated = false;

  void _beginFade() {
    _fade = Timer.periodic(const Duration(milliseconds: 250), (tick) {
      _attenuated = true;
      _playback.setSleepGain(1 - tick.tick / 120);
    });
  }

  void _restore() {
    if (!_attenuated) return;
    _attenuated = false;
    _playback.setSleepGain(1);
  }

  SleepTimerProvider(this._playback, {DateTime Function()? now})
    : _now = now ?? DateTime.now {
    _playback.addListener(_onPlayback);
  }

  /// Null for a custom duration or when off.
  SleepTimerPreset? get preset => _preset;
  bool get active => _preset != null || _deadline != null;

  /// Remaining time of a duration timer; null when off or for "end of
  /// track".
  Duration? get remaining {
    final deadline = _deadline;
    if (deadline == null) return null;
    final left = deadline.difference(_now());
    return left.isNegative ? Duration.zero : left;
  }

  void start(SleepTimerPreset preset) => _start(preset.duration, preset);

  void startDuration(Duration duration) {
    if (duration <= Duration.zero || duration >= const Duration(days: 1)) {
      throw ArgumentError.value(duration, 'duration');
    }
    _start(duration, null);
  }

  void _start(Duration? duration, SleepTimerPreset? preset) {
    _clear();
    _preset = preset;
    if (duration == null) {
      _playback.stopAfterCurrent = true;
    } else {
      _deadline = _now().add(duration);
      _fire = Timer(duration, _expire);
      if (duration >= const Duration(seconds: 30)) {
        _fade = Timer(duration - const Duration(seconds: 30), _beginFade);
      }
    }
    notifyListeners();
  }

  void cancel() {
    if (!active) return;
    _clear();
    notifyListeners();
  }

  void _expire() {
    _clear(restore: false);
    unawaited(_playback.pause().whenComplete(_restore));
    notifyListeners();
  }

  /// "End of track" took effect (the player reset the flag) or it was turned
  /// off elsewhere -> the timer is finished.
  void _onPlayback() {
    if (_preset == SleepTimerPreset.endOfTrack && !_playback.stopAfterCurrent) {
      _preset = null;
      notifyListeners();
    }
  }

  void _clear({bool restore = true}) {
    _fade?.cancel();
    _fade = null;
    if (restore) _restore();
    _fire?.cancel();
    _fire = null;
    _deadline = null;
    if (_preset == SleepTimerPreset.endOfTrack) {
      _preset = null; // Clear first so _onPlayback won't notify twice
      _playback.stopAfterCurrent = false;
    }
    _preset = null;
  }

  @override
  void dispose() {
    _playback.removeListener(_onPlayback);
    _clear();
    super.dispose();
  }
}
