import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/controllers/stopwatch_controller.dart';
import 'package:stopwatch/controllers/display_config_controller.dart';
import 'package:stopwatch/widgets/stop_timer/analog_clock_display.dart';
import 'package:stopwatch/widgets/stop_timer/digital_clock_display.dart';
import 'package:stopwatch/widgets/control/stopwatch_controls.dart';
import 'package:stopwatch/widgets/timedisplay_widget.dart';

class StopTimerView extends ConsumerWidget {
  const StopTimerView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stopwatchCtrl = ref.watch(stopwatchProvider);
    final displayStyle = ref.watch(displayConfigProvider).style;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: switch (displayStyle) {
        DisplayStyle.modern => Center(
          child: Transform.scale(
            scale: 0.8,
            child: AspectRatio(
              aspectRatio: 1672 / 941,
              child: Stack(
                children: [
                  DigitalClockDisplay(elapsed: stopwatchCtrl.timeNotifier),
                  const Positioned.fill(child: StopwatchControls()),
                ],
              ),
            ),
          ),
        ),

        DisplayStyle.retro => Center(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Stack(
                      children: [
                        AnalogClockDisplay(elapsed: stopwatchCtrl.timeNotifier),
                        const Positioned.fill(child: StopwatchControls()),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              TimeDisplay(),
            ],
          ),
        ),
      },
    );
  }
}
