import 'package:flutter_test/flutter_test.dart';
import 'package:stopwatch/controllers/stopwatch_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('StopwatchController Unit Tests', () {
    late StopwatchController controller;

    setUp(() {
      controller = StopwatchController();
    });

    tearDown(() {
      controller.dispose();
    });

    test('Kezdeti állapot: a stopper áll és 0 az eltelt idő', () {
      expect(controller.isRunning, false);
      expect(controller.timeNotifier.value, Duration.zero);
    });

    test(
      'start() hatására a stopper eindul és eltelt id nagyobb mint 0',
      () async {
        late var lastElapsedTime = Duration.zero;
        controller.start();
        expect(controller.isRunning, true);
        for (var i = 0; i < 5; i++) {
          await Future.delayed(const Duration(seconds: 1));
          expect(controller.elapsed, greaterThan(lastElapsedTime));
          lastElapsedTime = controller.elapsed;
        }
      },
    );

    testWidgets('start() hatására a framenként felvesz értéket', (
      tester,
    ) async {
      late var lastTimeNotifierValue = Duration.zero;
      controller.start();
      for (var i = 0; i < 5; i++) {
        await tester.pump();
        expect(
          controller.timeNotifier.value,
          greaterThan(lastTimeNotifierValue),
        );
        lastTimeNotifierValue = controller.timeNotifier.value;
      }
      controller.pause();
    });

    /** Mélyebb mechanikai tudás kell hogy átlássam hogyan tudom teljesen adott pillanatot lekövetni tesztelés alatt
     *  testWidgets('ticker frissítésére folyamatosan felveszi az értéket', (
          tester,
        ) async {
          controller.start();
          for (var i = 0; i < 10; i++) {
            await tester.pump();
            var timeDifference = controller.elapsed - controller.timeNotifier.value;
            expect((timeDifference).inMilliseconds, lessThanOrEqualTo(2));
          }
          controller.pause();
        });
    */

    test('Többszöri start() meghívásár nem zavarja meg a folyamatot', () async {
      late var lastElapsedTime = Duration.zero;
      controller.start();
      for (var i = 0; i < 5; i++) {
        controller.start();
        await Future.delayed(const Duration(seconds: 1));
        expect(controller.isRunning, true);
        expect(controller.elapsed, greaterThan(lastElapsedTime));
        lastElapsedTime = controller.elapsed;
      }
    });

    test('pause() leállítja a futást', () async {
      controller.start();
      await Future.delayed(const Duration(seconds: 1));
      controller.pause();
      expect(controller.isRunning, false);
      expect(controller.elapsed, greaterThan(Duration.zero));
    });

    test('reset() hatására a stopper nullázódik', () async {
      late var lastElapsedTime = Duration.zero;
      controller.start();
      await Future.delayed(const Duration(seconds: 1));
      controller.pause();
      controller.reset();
      lastElapsedTime = controller.elapsed;
      expect(lastElapsedTime, Duration.zero);
    });
  });
}
