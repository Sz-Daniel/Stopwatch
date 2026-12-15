import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/controllers/display_config_controller.dart';

class BackgroundDesign extends ConsumerWidget {
  final Widget child;

  const BackgroundDesign({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final background = ref.watch(displayConfigProvider).config.background;
    return Container(
      decoration: BoxDecoration(
        color: background.backgroundColor,
        image: background.backgroundAsset != null
            ? DecorationImage(
                image: ExactAssetImage(
                  background.backgroundAsset!,
                  scale: background.imageScale,
                ),
                repeat: background.imageRepeat,
              )
            : null,
      ),

      child: SafeArea(
        bottom: background.safeAreaBottom,
        child: Padding(
          padding: background.padding,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final frameWidth = constraints.maxWidth > background.maxFrameWidth
                  ? background.maxFrameWidth
                  : constraints.maxWidth;

              return Center(
                child: SizedBox(
                  width: frameWidth,
                  height: constraints.maxHeight,
                  child: child,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
