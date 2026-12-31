import 'dart:math';

import 'package:fake_async/fake_async.dart';
import 'package:flutify_app/l10n/app_locale.dart';
import 'package:flutify_app/providers/playback_provider.dart';
import 'package:flutify_app/providers/sleep_timer_provider.dart';
import 'package:flutify_app/services/storage_service.dart';
import 'package:flutify_app/ui/widgets/sleep_timer/sleep_timer_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes/fake_audio_player_service.dart';
import 'fakes/fake_track_audio_source.dart';
import 'fixtures/sample_catalog.dart';

/// Sleep timer: pauses when the duration is up, stops at the end of the
/// track without moving on in end-of-track mode, and cancels.
void main() {
  const a = SampleCatalog.track1;
  const b = SampleCatalog.track2;

  late FakeAudioPlayerService audio;
  late PlaybackProvider playback;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();
    audio = FakeAudioPlayerService();
    playback = PlaybackProvider(
      audio,
      storage.playback,
      random: Random(1),
      audioLoader: FakeTrackAudioSource(),
    );
    await playback.playTrack(a, contextQueue: [a, b]);
    audio.stateController.add(PlayerState(true, ProcessingState.ready));
  });

  tearDown(() => playback.dispose());

  test(
    'custom hours and minutes replace the deadline without ticking the whole app',
    () {
      fakeAsync((async) {
        final timer = SleepTimerProvider(
          playback,
          now: () => DateTime(2026).add(async.elapsed),
        );
        expect(() => timer.startDuration(Duration.zero), throwsArgumentError);
        timer.startDuration(const Duration(minutes: 7));
        async.elapse(const Duration(minutes: 3));
        timer.startDuration(const Duration(hours: 1, minutes: 23));
        var changes = 0;
        timer.addListener(() => changes++);
        async.elapse(const Duration(hours: 1, minutes: 22, seconds: 59));
        expect(changes, 0);
        expect(audio.isPlaying, isTrue);
        expect(timer.remaining, const Duration(seconds: 1));
        async.elapse(const Duration(seconds: 1));
        expect(changes, 1);
        expect(timer.active, isFalse);
        expect(audio.isPlaying, isFalse);
        timer.dispose();
      });
    },
  );

  test('sleep gain is temporary and follows the latest user volume', () {
    fakeAsync((clock) {
      final timer = SleepTimerProvider(playback);
      playback.setVolume(.8);
      timer.startDuration(const Duration(minutes: 1));
      clock.elapse(const Duration(seconds: 30));
      expect(audio.lastVolume, closeTo(.8, .005));
      clock.elapse(const Duration(seconds: 15));
      expect(audio.lastVolume, closeTo(.4, .005));
      expect(playback.volume, .8);
      playback.setVolume(.6);
      timer.cancel();
      expect(audio.lastVolume, closeTo(.6, .005));
      timer.startDuration(const Duration(minutes: 1));
      clock.elapse(const Duration(seconds: 59));
      expect(audio.lastVolume, lessThan(.03));
      clock.elapse(const Duration(seconds: 1));
      expect(audio.isPlaying, isFalse);
      expect(audio.lastVolume, closeTo(.6, .005));
      timer.dispose();
    });
  });

  testWidgets('remaining minutes round up and refresh after resume', (
    tester,
  ) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final timer = SleepTimerProvider(playback, now: tester.binding.clock.now);
    addTearDown(timer.dispose);
    timer.startDuration(const Duration(minutes: 24));
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fa'),
        supportedLocales: AppLocale.supportedLocales,
        localizationsDelegates: AppLocale.delegates,
        home: RemainingMinutes(
          timer: timer,
          builder: (_, digits) => Text(digits),
        ),
      ),
    );
    expect(find.text('۲۴'), findsOneWidget);
    await tester.pump(const Duration(seconds: 59));
    expect(find.text('۲۴'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('۲۳'), findsOneWidget);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump(const Duration(minutes: 2));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(find.text('۲۱'), findsOneWidget);
    timer.cancel();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('duration preset pauses when it expires and counts down meanwhile', () {
    fakeAsync((async) {
      final timer = SleepTimerProvider(
        playback,
        now: () => DateTime(2026).add(async.elapsed),
      );
      timer.start(SleepTimerPreset.minutes5);
      expect(timer.remaining, const Duration(minutes: 5));

      async.elapse(const Duration(minutes: 2));
      expect(timer.remaining, const Duration(minutes: 3));
      expect(audio.isPlaying, isTrue);

      async.elapse(const Duration(minutes: 3));
      expect(audio.isPlaying, isFalse);
      expect(timer.active, isFalse);
      timer.dispose();
    });
  });

  test(
    'end of track stops at the end instead of advancing, then turns itself off',
    () async {
      final timer = SleepTimerProvider(playback);
      timer.start(SleepTimerPreset.endOfTrack);
      expect(playback.stopAfterCurrent, isTrue);
      expect(timer.remaining, isNull);

      audio.emitCompleted();
      await Future<void>.delayed(Duration.zero);
      expect(playback.currentTrack?.id, a.id);
      expect(audio.isPlaying, isFalse);
      expect(audio.seeks.last, Duration.zero);
      expect(timer.active, isFalse);

      // Afterwards, finishing normally moves on to the next track (the real
      // player enters ready first after returning to the start)
      audio.stateController.add(PlayerState(true, ProcessingState.ready));
      audio.emitCompleted();
      await Future<void>.delayed(Duration.zero);
      expect(playback.currentTrack?.id, b.id);
      timer.dispose();
    },
  );

  test('cancel and switching presets', () {
    fakeAsync((async) {
      final timer = SleepTimerProvider(
        playback,
        now: () => DateTime(2026).add(async.elapsed),
      );
      timer.start(SleepTimerPreset.endOfTrack);
      timer.start(SleepTimerPreset.minutes10);
      expect(playback.stopAfterCurrent, isFalse);
      expect(timer.preset, SleepTimerPreset.minutes10);

      timer.cancel();
      async.elapse(const Duration(minutes: 11));
      expect(audio.isPlaying, isTrue);
      expect(timer.active, isFalse);
      timer.dispose();
    });
  });
}
