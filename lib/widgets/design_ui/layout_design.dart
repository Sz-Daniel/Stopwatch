import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/widgets/control/style_control.dart';
import 'package:stopwatch/widgets/design_ui/background_design.dart';
import 'package:stopwatch/widgets/design_ui/frame_design.dart';
import 'package:stopwatch/widgets/design_ui/header_design.dart';
import 'package:stopwatch/widgets/design_ui/stage_design.dart';
import 'package:stopwatch/widgets/stop_timer/stop_timer_view.dart';
import 'package:stopwatch/controllers/display_config_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class LayoutDesign extends ConsumerWidget {
  const LayoutDesign({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRetro = ref.watch(displayConfigProvider).isRetro;

    return BackgroundDesign(
      child: FrameDesign(
        style: const StyleControl(),
        header: const HeaderDesign(),
        content: Stack(
          children: [
            const Column(
              children: [
                Expanded(flex: 4, child: Center(child: StopTimerView())),

                SizedBox(height: 12),

                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: StageDesign(),
                  ),
                ),
              ],
            ),

            if (isRetro)
              Positioned(
                top: -18,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Legend has it, only graphite can be erased with the RED side.',
                    style: GoogleFonts.nothingYouCouldDo(
                      fontSize: (MediaQuery.sizeOf(context).width * 0.008)
                          .clamp(12.0, 20.0),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
