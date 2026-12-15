import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/legacy.dart';

class StopwatchController extends ChangeNotifier {
  final Stopwatch _stopwatch = Stopwatch();
  Ticker? _ticker;

  Duration get elapsed => _stopwatch.elapsed;

  bool get isRunning => _stopwatch.isRunning;

  final ValueNotifier<Duration> timeNotifier = ValueNotifier<Duration>(
    Duration.zero,
  );

  Duration lastMillisec = Duration.zero;

  void start() {
    if (_stopwatch.isRunning) {
      return;
    }

    _ticker = Ticker((Duration elapsedFrameTime) {
      final timeCheck = _stopwatch.elapsed;
      if (timeCheck != lastMillisec) {
        lastMillisec = timeCheck;
        timeNotifier.value = timeCheck;
      }
    });

    _stopwatch.start();
    _ticker?.start();
    notifyListeners();
  }

  void pause() {
    if (!_stopwatch.isRunning) return;
    _stopwatch.stop();
    _ticker?.stop();
    _ticker?.dispose();
    _ticker = null;

    notifyListeners();
  }

  void reset() {
    _ticker?.stop();
    _ticker?.dispose();
    _ticker = null;

    lastMillisec = Duration.zero;
    timeNotifier.value = Duration.zero;

    _stopwatch.stop();
    _stopwatch.reset();

    notifyListeners();
  }

  @override
  void dispose() {
    _ticker?.stop();
    _ticker?.dispose();
    _ticker = null;

    timeNotifier.dispose();

    super.dispose();
  }
}

final stopwatchProvider = ChangeNotifierProvider<StopwatchController>((ref) {
  return StopwatchController();
});
