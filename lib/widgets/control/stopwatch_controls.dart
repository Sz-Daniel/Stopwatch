import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/controllers/lap_record_controller.dart';
import 'package:stopwatch/controllers/stopwatch_controller.dart';
import 'package:stopwatch/controllers/display_config_controller.dart';

class StopwatchControls extends ConsumerWidget {
  const StopwatchControls({super.key});

  Widget _buildControl({
    required Key key,
    required double baseSize,
    required double positionBase,
    required ControlButtonConfig config,
    required Color hitboxColor,
    required VoidCallback onTap,
  }) {
    final dynamicOffset = Offset(
      positionBase * config.positionFactor.dx,
      positionBase * config.positionFactor.dy,
    );

    return Align(
      alignment: Alignment.bottomLeft,
      child: Transform.translate(
        offset: dynamicOffset,
        child: GestureDetector(
          key: key,
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: SizedBox(
            width: baseSize * config.widthFactor,
            height: baseSize * config.heightFactor,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (config.asset != null)
                  Image.asset(config.asset!, fit: BoxFit.contain),
                ColoredBox(color: hitboxColor),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controls = ref.watch(displayConfigProvider).config.controls;
    return LayoutBuilder(
      builder: (context, constraints) {
        final baseSize = constraints.biggest.shortestSide;
        final positionBase = constraints.maxWidth;

        return Stack(
          children: [
            _buildControl(
              key: const Key('startButton'),
              config: controls.start,
              hitboxColor: controls.hitboxColor,
              baseSize: baseSize,
              positionBase: positionBase,
              onTap: () {
                ref.read(stopwatchProvider).start();
              },
            ),

            _buildControl(
              key: const Key('pauseButton'),
              config: controls.pause,
              hitboxColor: controls.hitboxColor,
              baseSize: baseSize,
              positionBase: positionBase,
              onTap: () {
                final stopwatch = ref.read(stopwatchProvider);
                if (stopwatch.isRunning) {
                  stopwatch.pause();
                } else if (stopwatch.elapsed > Duration.zero) {
                  stopwatch.start();
                }
              },
            ),

            _buildControl(
              key: const Key('resetButton'),
              config: controls.reset,
              hitboxColor: controls.hitboxColor,
              baseSize: baseSize,
              positionBase: positionBase,
              onTap: () {
                ref.read(stopwatchProvider).reset();
              },
            ),

            _buildControl(
              key: const Key('lapButton'),
              config: controls.lap,
              hitboxColor: controls.hitboxColor,
              baseSize: baseSize,
              positionBase: positionBase,
              onTap: () {
                ref
                    .read(lapProvider)
                    .recordLap(ref.read(stopwatchProvider).timeNotifier.value);
              },
            ),

            _buildControl(
              key: const Key('clearButton'),
              config: controls.clear,
              hitboxColor: controls.hitboxColor,
              baseSize: baseSize,
              positionBase: positionBase,
              onTap: () {
                ref.read(lapProvider).clearLaps();
              },
            ),
          ],
        );
      },
    );
  }
}
