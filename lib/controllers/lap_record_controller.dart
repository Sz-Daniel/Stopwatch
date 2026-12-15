import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';

class LapRecordController extends ChangeNotifier {
  List<Duration> _laps = [];

  List<Duration> get laps => _laps;

  void recordLap(Duration currentElapsed) {
    _laps = [..._laps, currentElapsed];
    notifyListeners();
  }

  void clearLaps() {
    _laps = [];
    notifyListeners();
  }
}

final lapProvider = ChangeNotifierProvider<LapRecordController>((ref) {
  return LapRecordController();
});
