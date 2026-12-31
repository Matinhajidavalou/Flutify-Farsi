import 'dart:async';

import 'package:flutter/cupertino.dart' show CupertinoPicker;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../../providers/sleep_timer_provider.dart';
import '../app_modal.dart';
import '../toast/app_toast.dart';

String timerDigits(AppLocalizations l10n, String input) =>
    l10n.localeName.startsWith('fa')
    ? input.replaceAllMapped(
        RegExp('[0-9]'),
        (m) => '۰۱۲۳۴۵۶۷۸۹'[int.parse(m[0]!)],
      )
    : input;

enum _Action { off, end }

class SleepTimerMenu {
  SleepTimerMenu._();

  static final showing = ValueNotifier(false);

  static Future<bool> show(BuildContext context) async {
    final timer = context.read<SleepTimerProvider?>();
    if (timer == null || showing.value) return false;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.maybeOf(context);
    showing.value = true;
    final Object? picked;
    try {
      picked = await showAppBottomSheet<Object>(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: true,
        builder: (_) => _SleepTimerSheet(timer: timer),
      );
    } finally {
      showing.value = false;
    }
    if (picked == null) return false;
    if (picked == _Action.off) {
      timer.cancel();
      AppToast.showOn(
        messenger,
        l10n.toastSleepTimerOff,
        icon: Icons.bedtime_off_rounded,
      );
    } else {
      final String label;
      if (picked is Duration) {
        timer.startDuration(picked);
        label = timerDigits(l10n, l10n.sleepTimerMinutes(picked.inMinutes));
      } else {
        timer.start(SleepTimerPreset.endOfTrack);
        label = l10n.sleepTimerEndOfTrack;
      }
      AppToast.showOn(
        messenger,
        l10n.toastSleepTimerSet(label),
        icon: Icons.bedtime_rounded,
        tone: ToastTone.success,
      );
    }
    return true;
  }
}

class _SleepTimerSheet extends StatefulWidget {
  final SleepTimerProvider timer;

  const _SleepTimerSheet({required this.timer});

  @override
  State<_SleepTimerSheet> createState() => _SleepTimerSheetState();
}

class _SleepTimerSheetState extends State<_SleepTimerSheet> {
  late final FixedExtentScrollController _hours;
  late final FixedExtentScrollController _minutes;
  late int hours, minutes;

  @override
  void initState() {
    super.initState();
    final remaining = widget.timer.remaining;
    final initial = remaining == null
        ? 0
        : (remaining.inMilliseconds / 60000).ceil().clamp(0, 1439);
    hours = initial ~/ 60;
    minutes = initial % 60;
    _hours = FixedExtentScrollController(initialItem: hours);
    _minutes = FixedExtentScrollController(initialItem: minutes);
  }

  @override
  void dispose() {
    _hours.dispose();
    _minutes.dispose();
    super.dispose();
  }

  Widget _wheel(
    String label,
    FixedExtentScrollController controller,
    int count,
    ValueChanged<int> onChanged,
  ) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          SizedBox(
            height: 180,
            child: Semantics(
              label: label,
              child: CupertinoPicker.builder(
                scrollController: controller,
                itemExtent: 44,
                childCount: count,
                useMagnifier: true,
                magnification: 1.08,
                onSelectedItemChanged: onChanged,
                itemBuilder: (_, i) => Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      timerDigits(l10n, i.toString().padLeft(2, '0')),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final timer = widget.timer;
    final theme = Theme.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.bedtime_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.sleepTimer,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: l10n.commonClose,
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _wheel(
                  l10n.sleepHoursLabel,
                  _hours,
                  24,
                  (i) => setState(() => hours = i),
                ),
                const SizedBox(width: 12),
                _wheel(
                  l10n.sleepMinutesLabel,
                  _minutes,
                  60,
                  (i) => setState(() => minutes = i),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton(
              key: const ValueKey('sleep-start'),
              onPressed: hours + minutes == 0
                  ? null
                  : () => Navigator.pop(
                      context,
                      Duration(hours: hours, minutes: minutes),
                    ),
              child: Text(l10n.sleepTimerStart),
            ),
            Text(
              l10n.sleepFadeHint,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, _Action.end),
              child: Text(l10n.sleepTimerEndOfTrack),
            ),
            ListenableBuilder(
              listenable: timer,
              builder: (context, _) {
                if (!timer.active) return const SizedBox.shrink();
                final left = timer.remaining;
                return Column(
                  children: [
                    if (left == null)
                      Text(
                        l10n.sleepTimerEndOfTrackActive,
                        textAlign: TextAlign.center,
                      )
                    else
                      RemainingMinutes(
                        timer: timer,
                        builder: (context, digits) => Text(
                          l10n.sleepMinutesLeft(digits),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    TextButton.icon(
                      key: const ValueKey('sleep-off'),
                      icon: const Icon(Icons.timer_off_outlined),
                      label: Text(l10n.sleepTimerOff),
                      onPressed: () => Navigator.pop(context, _Action.off),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Only the visible label needs a wake-up at the next minute boundary.
/// The playback deadline is scheduled independently by SleepTimerProvider.
class RemainingMinutes extends StatefulWidget {
  final SleepTimerProvider timer;
  final Widget Function(BuildContext, String) builder;
  const RemainingMinutes({
    super.key,
    required this.timer,
    required this.builder,
  });

  @override
  State<RemainingMinutes> createState() => _RemainingMinutesState();
}

class _RemainingMinutesState extends State<RemainingMinutes>
    with WidgetsBindingObserver {
  Timer? _update;
  int _minutes = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _schedule();
  }

  @override
  void didUpdateWidget(RemainingMinutes oldWidget) {
    super.didUpdateWidget(oldWidget);
    _schedule();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      setState(_schedule);
    } else {
      _update?.cancel();
    }
  }

  void _schedule() {
    _update?.cancel();
    final left = widget.timer.remaining ?? Duration.zero;
    _minutes = (left.inMicroseconds / Duration.microsecondsPerMinute).ceil();
    if (_minutes <= 1 ||
        WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      return;
    }
    _update = Timer(
      left - Duration(minutes: _minutes - 1),
      () => setState(_schedule),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _update?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, timerDigits(context.l10n, '$_minutes'));
}
