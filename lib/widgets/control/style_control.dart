import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/controllers/display_config_controller.dart';

class StyleControl extends ConsumerWidget {
  const StyleControl({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final styleControl = ref.watch(displayConfigProvider).config.styleControl;
    return TextButton(
      onPressed: () {
        ref.read(displayConfigProvider).toggleStyle();
      },
      child: Image.asset(
        styleControl.asset,
        width: styleControl.size,
        height: styleControl.size,
        fit: BoxFit.contain,
      ),
    );
  }
}
