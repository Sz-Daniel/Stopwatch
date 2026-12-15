import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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
    testWidgets('Start gomb megnyomására a kijelzés elkezd változni', (
      tester,
    ) async {
      await mainWidgetWrapper(tester, (container) async {
        await tester.tap(find.byKey(const Key('startButton')));
        await tester.pump();
        expect(
          container.read(stopwatchProvider).timeNotifier.value,
          greaterThan(Duration.zero),
        );
      });
    });

    //Egybefűztem több tesztet így könnyebb a funkcionalitást átlátni
    testWidgets('Gombok tesztje.', (tester) async {
      await mainWidgetWrapper(tester, (container) async {
        print('Start  button elindítja a folyamatot');
        await tester.tap(find.byKey(const Key('startButton')));
        await tester.pump();
        expect(
          container.read(stopwatchProvider).timeNotifier.value,
          greaterThan(Duration.zero),
        );

        print('Pause button leállítja a folyamatot');
        await tester.tap(find.byKey(const Key('pauseButton')));
        var lastTimeNotifierValue = container
            .read(stopwatchProvider)
            .timeNotifier
            .value;
        await tester.pump();
        expect(
          container.read(stopwatchProvider).timeNotifier.value,
          equals(lastTimeNotifierValue),
        );

        print('Pause button leállítása után újra folytatja a folyamatot');
        await tester.tap(find.byKey(const Key('pauseButton')));
        await tester.pump();
        expect(
          container.read(stopwatchProvider).timeNotifier.value,
          greaterThan(lastTimeNotifierValue),
        );

        print('Reset button nulláza az idt és megállítja a folyamatot');
        lastTimeNotifierValue = container
            .read(stopwatchProvider)
            .timeNotifier
            .value;
        await tester.tap(find.byKey(const Key('resetButton')));
        expect(
          container.read(stopwatchProvider).timeNotifier.value,
          equals(Duration.zero),
        );
        await tester.pump();
        expect(
          container.read(stopwatchProvider).timeNotifier.value,
          equals(Duration.zero),
        );
      });
    });
  });
}
