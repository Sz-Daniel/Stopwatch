import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/controllers/lap_record_controller.dart';
import 'package:stopwatch/controllers/display_config_controller.dart';

class LapListView extends ConsumerWidget {
  const LapListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final laps = ref.watch(lapProvider).laps;
    final lapListView = ref.watch(displayConfigProvider).config.lapListView;

    if (laps.isEmpty) {
      return const Center(child: Text(''));
    }

    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(laps.length, (index) {
                final duration = laps[index];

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

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('#${index + 1}', style: lapListView.textStyle),
                      const SizedBox(width: 12),
                      Text('$formattedText', style: lapListView.textStyle),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    );
  }
}
