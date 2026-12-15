import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/controllers/display_config_controller.dart';
import 'package:stopwatch/widgets/lap_list/lap_list_view.dart';

class StageDesign extends ConsumerWidget {
  const StageDesign({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stage = ref.watch(displayConfigProvider).config.stage;
    return Container(
      decoration: BoxDecoration(
        color: stage.backgroundColor,
        borderRadius: BorderRadius.circular(stage.borderRadius),
      ),
      padding: stage.padding,
      child: Column(
        children: [
          const SizedBox(height: 16),

          const Expanded(child: LapListView()),
        ],
      ),
    );
  }
}
