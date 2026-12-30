import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../../providers/sleep_timer_provider.dart';
import 'sleep_timer_menu.dart';

class SleepTimerIndicator extends StatelessWidget {
  final ButtonStyle? style;
  final bool alwaysVisible;

  const SleepTimerIndicator({
    super.key,
    this.style,
    this.alwaysVisible = false,
  });

  static bool isActive(BuildContext context) =>
      context.select<SleepTimerProvider?, bool>((t) => t?.active ?? false);

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<SleepTimerProvider?>();
    if (timer == null || (!alwaysVisible && !timer.active)) {
      return const SizedBox.shrink();
    }
    return IconButton(
      icon: Icon(
        timer.active ? Icons.bedtime_rounded : Icons.bedtime_outlined,
        size: alwaysVisible ? 21 : 18,
      ),
      color: timer.active
          ? Theme.of(context).colorScheme.primary
          : Colors.white,
      tooltip: context.l10n.sleepTimer,
      style: style,
      onPressed: () => SleepTimerMenu.show(context),
    );
  }
}
