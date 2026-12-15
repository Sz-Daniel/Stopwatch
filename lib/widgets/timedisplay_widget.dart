import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/controllers/stopwatch_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class TimeDisplay extends ConsumerWidget {
  const TimeDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stopwatch = ref.watch(stopwatchProvider);

    return ValueListenableBuilder<Duration>(
      valueListenable: stopwatch.timeNotifier,
      builder: (context, lap, child) {
        final minutes = lap.inMinutes.toString().padLeft(2, '0');
        final seconds = lap.inSeconds.remainder(60).toString().padLeft(2, '0');
        final milliseconds = lap.inMilliseconds
            .remainder(1000)
            .toString()
            .padLeft(3, '0');

        final formattedText = '$minutes:$seconds.$milliseconds';

        return Text(
          '$formattedText',
          style: GoogleFonts.nothingYouCouldDo(fontSize: 24),
        );
      },
    );
  }
}
