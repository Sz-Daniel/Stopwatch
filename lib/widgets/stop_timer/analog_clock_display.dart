import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class AnalogClockDisplay extends StatelessWidget {
  final ValueListenable<Duration> elapsed;

  final double size;
  final String backgroundAsset;

  final double minuteHandLength;
  final double minuteHandThickness;
  final Color minuteHandColor;

  final double secondHandLength;
  final double secondHandThickness;
  final Color secondHandColor;

  final double millisecondHandLength;
  final double millisecondHandThickness;
  final Color millisecondHandColor;

  const AnalogClockDisplay({
    super.key,
    required this.elapsed,
    this.size = 500,
    this.backgroundAsset = 'assets/clock_retro.png',
    this.minuteHandLength = 105,
    this.minuteHandThickness = 8,
    this.minuteHandColor = Colors.black,
    this.secondHandLength = 130,
    this.secondHandThickness = 4,
    this.secondHandColor = Colors.black87,
    this.millisecondHandLength = 40,
    this.millisecondHandThickness = 2,
    this.millisecondHandColor = Colors.red,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final clockSize = constraints.biggest.shortestSide;

          final scale = clockSize / size;

          final horizontalOffset = (constraints.maxWidth - clockSize) / 2;

          final verticalOffset = (constraints.maxHeight - clockSize) / 2;

          final mainCenter = Offset(
            horizontalOffset + clockSize * 0.494,
            verticalOffset + clockSize * 0.601,
          );

          final subDialCenter = Offset(
            horizontalOffset + clockSize * 0.494,
            verticalOffset + clockSize * 0.760,
          );
          return AnimatedBuilder(
            animation: elapsed,
            child: Positioned.fill(
              child: Image.asset(backgroundAsset, fit: BoxFit.contain),
            ),
            builder: (context, background) {
              final duration = elapsed.value;

              final minuteValue =
                  duration.inMicroseconds / Duration.microsecondsPerMinute;

              final secondValue =
                  duration.inMicroseconds / Duration.microsecondsPerSecond;

              final millisecondValue = duration.inMicroseconds / 10000.0;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  background!,

                  _buildHand(
                    center: mainCenter,
                    currentValue: minuteValue,
                    range: 60,
                    length: minuteHandLength * scale,
                    thickness: minuteHandThickness * scale,
                    color: minuteHandColor,
                  ),

                  _buildHand(
                    center: mainCenter,
                    currentValue: secondValue,
                    range: 60,
                    length: secondHandLength * scale,
                    thickness: secondHandThickness * scale,
                    color: secondHandColor,
                  ),

                  _buildHand(
                    center: subDialCenter,
                    currentValue: millisecondValue,
                    range: 100,
                    length: millisecondHandLength * scale,
                    thickness: millisecondHandThickness * scale,
                    color: millisecondHandColor,
                  ),

                  _buildCenterPoint(
                    center: mainCenter,
                    diameter: 15 * scale,
                    color: Colors.black,
                  ),

                  _buildCenterPoint(
                    center: subDialCenter,
                    diameter: 10 * scale,
                    color: Colors.black,
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildHand({
    required Offset center,
    required double currentValue,
    required double range,
    required double length,
    required double thickness,
    required Color color,
  }) {
    final turns = currentValue / range;
    final angle = turns * 2 * math.pi;

    return Positioned(
      left: center.dx - thickness / 2,
      top: center.dy - length,
      width: thickness,
      height: length,
      child: Transform.rotate(
        angle: angle,
        alignment: Alignment.bottomCenter,
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(thickness),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 2,
                offset: const Offset(1, 1),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCenterPoint({
    required Offset center,
    required double diameter,
    required Color color,
  }) {
    return Positioned(
      left: center.dx - diameter / 2,
      top: center.dy - diameter / 2,
      width: diameter,
      height: diameter,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: Border.all(color: Colors.white38, width: 1),
        ),
      ),
    );
  }
}
