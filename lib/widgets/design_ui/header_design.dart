import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/controllers/display_config_controller.dart';

class HeaderDesign extends ConsumerWidget {
  final double flutterLogoHeight;

  const HeaderDesign({super.key, this.flutterLogoHeight = 38});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final header = ref.watch(displayConfigProvider).config.header;
    final mediaQueryWidth = MediaQuery.sizeOf(context).width;

    final flutterHeight = (mediaQueryWidth * 0.05).clamp(
      28.0,
      header.flutterLogoHeight,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          header.flutterLogoAsset,
          height: flutterHeight,
          fit: BoxFit.contain,
        ),
      ],
    );
  }
}
