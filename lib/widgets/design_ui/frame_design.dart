import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/controllers/display_config_controller.dart';

class FrameDesign extends ConsumerWidget {
  final Widget header;
  final Widget content;
  final Widget style;

  const FrameDesign({
    super.key,
    required this.header,
    required this.content,
    required this.style,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final frame = ref.watch(displayConfigProvider).config.frame;
    return Container(
      width: double.infinity,
      height: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: frame.backgroundColor,
        borderRadius: BorderRadius.circular(frame.borderRadius),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: frame.headerPadding,
            color: frame.headerColor,
            child: Stack(
              alignment: Alignment.center,
              children: [header, style],
            ),
          ),

          Expanded(
            child: Padding(padding: frame.contentPadding, child: content),
          ),
        ],
      ),
    );
  }
}
