import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stopwatch/controllers/lap_record_controller.dart';
import 'package:stopwatch/controllers/stopwatch_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stopwatch/main.dart';

Future<void> mainWidgetWrapper(
  WidgetTester tester,
  Future<void> Function(ProviderContainer container) body,
) async {
  final container = ProviderContainer();

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(home: StopwatchPage()),
    ),
  );

  await body(container);

  container.dispose();
}

void main() {
  group("buttons widget test", () {
    //Egybefűztem több tesztet így könnyebb a funkcionalitást átlátni
    testWidgets('Start gomb megnyomására elindul.', (tester) async {
      await mainWidgetWrapper(tester, (container) async {
        await tester.tap(find.byKey(const Key('startButton')));
        await tester.pump();
        expect(
          container.read(stopwatchProvider).timeNotifier.value,
          greaterThan(Duration.zero),
        );

        print('Lap button rögzít egy időt');
        expect(container.read(lapProvider).laps, isEmpty);
        await tester.pump();
        await tester.tap(find.byKey(const Key('lapButton')));
        expect(container.read(lapProvider).laps, isNotEmpty);
        expect(
          container.read(lapProvider).laps[0],
          equals(container.read(stopwatchProvider).timeNotifier.value),
        );

        print('Clear Lap button kitörli a listát');
        await tester.tap(find.byKey(const Key('clearButton')));
        expect(container.read(lapProvider).laps, isEmpty);
      });
    });
  });
}
