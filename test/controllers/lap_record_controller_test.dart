import 'package:flutter_test/flutter_test.dart';
import 'package:stopwatch/controllers/lap_record_controller.dart';

void main() {
  group('LapRecordController Unit Tests', () {
    late LapRecordController controller;

    setUp(() {
      controller = LapRecordController();
    });

    test('Kezdetben a köridők listája üres', () {
      expect(controller.laps, isEmpty);
    });

    test('recordLap() hozzáad egy új időt a listához', () {
      const testLap = Duration(seconds: 1);

      controller.recordLap(testLap);

      expect(controller.laps.length, 1);
      expect(controller.laps.first, testLap);
    });

    test('clearLaps() kiüríti a rögzített köridőket', () {
      controller.recordLap(const Duration(seconds: 5));
      controller.recordLap(const Duration(seconds: 10));

      controller.clearLaps();

      expect(controller.laps, isEmpty);
    });
  });
}
