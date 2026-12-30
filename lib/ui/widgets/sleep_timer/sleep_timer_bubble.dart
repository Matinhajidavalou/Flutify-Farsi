import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../../providers/sleep_timer_provider.dart';
import '../../../theme/md3e_typography.dart';
import 'sleep_timer_menu.dart';

/// Above navigation so changing tabs and opening the player don't reset it.
class SleepTimerBubble extends StatelessWidget {
  final GlobalKey<NavigatorState> navigator;
  const SleepTimerBubble({super.key, required this.navigator});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<SleepTimerProvider?>();
    if (timer?.remaining == null) return const SizedBox.shrink();
    return ValueListenableBuilder<bool>(
      valueListenable: SleepTimerMenu.showing,
      builder: (context, showing, _) {
        if (showing) return const SizedBox.shrink();
        return SafeArea(
          child: Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 4, top: 56),
              child: RemainingMinutes(
                timer: timer!,
                builder: (context, digits) => Semantics(
                  label: context.l10n.sleepMinutesLeft(digits),
                  button: true,
                  child: GestureDetector(
                    key: const ValueKey('sleep-bubble'),
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      final target = navigator.currentState?.overlay?.context;
                      if (target != null) SleepTimerMenu.show(target);
                    },
                    child: ExcludeSemantics(
                      child: SizedBox.square(
                        dimension: 48,
                        child: Center(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xF017302D),
                              border: Border.all(
                                color: const Color(0x8899FFD1),
                              ),
                            ),
                            child: SizedBox.square(
                              dimension: 34,
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    digits,
                                    style: const TextStyle(
                                      inherit: false,
                                      fontFamily: MD3ETypography.persianFamily,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16,
                                      color: Color(0xFFA4FFDA),
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
