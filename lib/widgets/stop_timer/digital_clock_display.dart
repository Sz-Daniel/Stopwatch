import 'package:flutter/material.dart';
import 'package:segment_display/segment_display.dart';
import 'package:flutter/foundation.dart';

class DigitalClockDisplay extends StatelessWidget {
  final ValueListenable<Duration> elapsed;

  final double size;
  final double characterSpacing;
  final Color enabledColor;
  final Color disabledColor;
  final Color backgroundColor;
  final String backgroundAsset;

  const DigitalClockDisplay({
    super.key,
    required this.elapsed,
    this.size = 12,
    this.characterSpacing = 6,
    this.enabledColor = const Color(0xFF78E85B),
    this.disabledColor = const Color(0x1478E85B),
    this.backgroundColor = Colors.transparent,
    this.backgroundAsset = 'assets/clock_modern.png',
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: elapsed,
      builder: (context, child) {
        final duration = elapsed.value;

        final minutes = duration.inMinutes.toString().padLeft(2, '0');
        final seconds = duration.inSeconds
            .remainder(60)
            .toString()
            .padLeft(2, '0');
        final milliseconds = duration.inMilliseconds
            .remainder(1000)
            .toString()
            .padLeft(3, '0');

        final formattedText = '$minutes:$seconds.$milliseconds';

        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(backgroundAsset, fit: BoxFit.contain),
            Align(
              alignment: const Alignment(0, 0.04),
              child: FractionallySizedBox(
                widthFactor: 0.78,
                heightFactor: 0.34,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: SevenSegmentDisplay(
                    value: formattedText,
                    size: size,
                    characterSpacing: characterSpacing,
                    backgroundColor: backgroundColor,
                    segmentStyle: HexSegmentStyle(
                      enabledColor: enabledColor,
                      disabledColor: disabledColor,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
