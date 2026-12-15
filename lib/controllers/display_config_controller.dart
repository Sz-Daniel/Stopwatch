import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:google_fonts/google_fonts.dart';

enum DisplayStyle { modern, retro }

//Test Case const Color controlHitboxColor = Color(0x66FF0000);
const Color controlHitboxColor = Colors.transparent;

class DisplayConfig {
  final BackgroundConfig background;
  final FrameConfig frame;
  final HeaderConfig header;

  final StageConfig stage;
  final ControlsConfig controls;
  final StyleControlConfig styleControl;
  final LapListViewConfig lapListView;

  const DisplayConfig({
    required this.background,
    required this.frame,
    required this.header,

    required this.stage,
    required this.controls,
    required this.styleControl,
    required this.lapListView,
  });
}

class BackgroundConfig {
  final Color backgroundColor;
  final String? backgroundAsset;
  final ImageRepeat imageRepeat;
  final double imageScale;
  final EdgeInsets padding;
  final double maxFrameWidth;
  final bool safeAreaBottom;

  const BackgroundConfig({
    required this.backgroundColor,
    this.backgroundAsset,
    this.imageRepeat = ImageRepeat.noRepeat,
    this.imageScale = 1,
    required this.padding,
    required this.maxFrameWidth,
    this.safeAreaBottom = false,
  });
}

class FrameConfig {
  final Color backgroundColor;
  final Color headerColor;
  final double borderRadius;
  final EdgeInsets contentPadding;
  final EdgeInsets headerPadding;

  const FrameConfig({
    required this.backgroundColor,
    required this.headerColor,
    required this.borderRadius,
    required this.contentPadding,
    required this.headerPadding,
  });
}

class HeaderConfig {
  final String flutterLogoAsset;

  final double flutterLogoHeight;

  const HeaderConfig({
    required this.flutterLogoAsset,

    required this.flutterLogoHeight,
  });
}

class ClockConfig {
  final double scale;
  final String backgroundAsset;

  final Color minuteHandColor;
  final Color secondHandColor;
  final Color millisecondHandColor;

  final Color segmentEnabledColor;
  final Color segmentDisabledColor;

  const ClockConfig({
    required this.scale,
    required this.backgroundAsset,
    required this.minuteHandColor,
    required this.secondHandColor,
    required this.millisecondHandColor,
    required this.segmentEnabledColor,
    required this.segmentDisabledColor,
  });
}

class StageConfig {
  final Color backgroundColor;
  final double borderRadius;
  final EdgeInsets padding;

  const StageConfig({
    required this.backgroundColor,
    required this.borderRadius,
    required this.padding,
  });
}

class ControlButtonConfig {
  final double widthFactor;
  final double heightFactor;
  final Offset positionFactor;
  final String? asset;

  const ControlButtonConfig({
    required this.widthFactor,
    required this.heightFactor,
    required this.positionFactor,
    this.asset,
  });
}

class ControlsConfig {
  final ControlButtonConfig start;
  final ControlButtonConfig pause;
  final ControlButtonConfig reset;
  final ControlButtonConfig lap;
  final ControlButtonConfig clear;

  final Color hitboxColor;

  const ControlsConfig({
    required this.start,
    required this.pause,
    required this.reset,
    required this.lap,
    required this.clear,
    required this.hitboxColor,
  });
}

class StyleControlConfig {
  final String asset;
  final double size;

  const StyleControlConfig({required this.asset, required this.size});
}

class LapListViewConfig {
  final TextStyle textStyle;

  const LapListViewConfig({required this.textStyle});
}

class DisplayConfigController extends ChangeNotifier {
  DisplayStyle _style = DisplayStyle.modern;

  DisplayStyle get style => _style;

  bool get isModern => _style == DisplayStyle.modern;

  bool get isRetro => _style == DisplayStyle.retro;

  DisplayConfig get config {
    return switch (_style) {
      DisplayStyle.modern => _modernConfig,
      DisplayStyle.retro => _retroConfig,
    };
  }

  void toggleStyle() {
    _style = switch (_style) {
      DisplayStyle.modern => DisplayStyle.retro,
      DisplayStyle.retro => DisplayStyle.modern,
    };

    notifyListeners();
  }

  void setStyle(DisplayStyle newStyle) {
    if (_style == newStyle) {
      return;
    }

    _style = newStyle;
    notifyListeners();
  }

  late final DisplayConfig _modernConfig = DisplayConfig(
    background: const BackgroundConfig(
      backgroundColor: Color(0xFF202124),
      padding: EdgeInsets.fromLTRB(16, 40, 16, 16),
      maxFrameWidth: 900,
      safeAreaBottom: false,
    ),

    frame: const FrameConfig(
      backgroundColor: Color(0xFF232529),
      headerColor: Color(0xFF36383C),
      borderRadius: 28,
      contentPadding: EdgeInsets.all(16),
      headerPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
    ),

    header: const HeaderConfig(
      flutterLogoAsset: 'assets/flutter_logo_modern.png',

      flutterLogoHeight: 44,
    ),

    stage: StageConfig(
      backgroundColor: const Color(0x2634A853),
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
    ),

    controls: const ControlsConfig(
      hitboxColor: controlHitboxColor,

      start: ControlButtonConfig(
        widthFactor: 0.32,
        heightFactor: 0.08,
        positionFactor: Offset(0.088, -0.440),
      ),

      lap: ControlButtonConfig(
        widthFactor: 0.32,
        heightFactor: 0.08,
        positionFactor: Offset(0.300, -0.440),
      ),

      pause: ControlButtonConfig(
        widthFactor: 0.32,
        heightFactor: 0.08,
        positionFactor: Offset(0.516, -0.440),
      ),

      reset: ControlButtonConfig(
        widthFactor: 0.32,
        heightFactor: 0.08,
        positionFactor: Offset(0.726, -0.440),
      ),

      clear: ControlButtonConfig(
        widthFactor: 0.32,
        heightFactor: 0.08,
        positionFactor: Offset(0.406, -0.095),
      ),
    ),

    styleControl: const StyleControlConfig(
      asset: 'assets/style_modern.png',
      size: 88,
    ),

    lapListView: LapListViewConfig(
      textStyle: GoogleFonts.roboto(
        fontSize: 24,
        fontStyle: FontStyle.italic,
        color: Colors.white70,
      ),
    ),
  );

  late final DisplayConfig _retroConfig = DisplayConfig(
    background: const BackgroundConfig(
      backgroundColor: Color(0xFFF5EFE6),
      backgroundAsset: 'assets/background_retro.png',
      imageRepeat: ImageRepeat.repeat,
      imageScale: 3,
      padding: EdgeInsets.fromLTRB(16, 40, 16, 16),
      maxFrameWidth: 900,
      safeAreaBottom: true,
    ),

    frame: const FrameConfig(
      backgroundColor: Color(0xFFE7DDCB),
      headerColor: Color(0xFFD4C5AA),
      borderRadius: 28,
      contentPadding: EdgeInsets.all(16),
      headerPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
    ),

    header: const HeaderConfig(
      flutterLogoAsset: 'assets/flutter_logo_retro.png',

      flutterLogoHeight: 44,
    ),

    stage: StageConfig(
      backgroundColor: Colors.transparent,
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
    ),

    controls: const ControlsConfig(
      hitboxColor: controlHitboxColor,

      start: ControlButtonConfig(
        widthFactor: 0.10,
        heightFactor: 0.10,
        positionFactor: Offset(0.145, -0.590),
      ),
      lap: ControlButtonConfig(
        widthFactor: 0.10,
        heightFactor: 0.10,
        positionFactor: Offset(0.440, -0.730),
      ),

      pause: ControlButtonConfig(
        widthFactor: 0.10,
        heightFactor: 0.10,
        positionFactor: Offset(0.740, -0.590),
      ),

      reset: ControlButtonConfig(
        widthFactor: 0.10,
        heightFactor: 0.10,
        positionFactor: Offset(0.790, -0.200),
      ),

      clear: ControlButtonConfig(
        widthFactor: 0.30,
        heightFactor: 0.30,
        positionFactor: Offset(0.850, -0.350),
        asset: 'assets/clear_retro.png',
      ),
    ),

    styleControl: const StyleControlConfig(
      asset: 'assets/style_retro.png',
      size: 88,
    ),

    lapListView: LapListViewConfig(
      textStyle: GoogleFonts.nothingYouCouldDo(fontSize: 24),
    ),
  );
}

final displayConfigProvider = ChangeNotifierProvider<DisplayConfigController>((
  ref,
) {
  return DisplayConfigController();
});
