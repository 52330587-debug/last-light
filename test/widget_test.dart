import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:last_light/main.dart';

Future<void> openApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(430, 1200);
  tester.view.devicePixelRatio = 1;

  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(const MyApp());
}

void main() {
  testWidgets('Application displays initial dashboard',
          (tester) async {
        await openApp(tester);

        expect(find.text('LAST LIGHT'), findsOneWidget);
        expect(find.text('100%'), findsOneWidget);
        expect(find.text('1600 Wh'), findsOneWidget);
        expect(find.text('0 W'), findsOneWidget);
      });

  testWidgets('Emergency mode activates essential appliances',
          (tester) async {
        await openApp(tester);

        await tester.tap(
          find.text('Activate Emergency Mode'),
        );

        await tester.pump();

        expect(find.text('182 W'), findsOneWidget);
        expect(
          find.text('Emergency Mode Active'),
          findsOneWidget,
        );
      });

  testWidgets('Simulation starts, pauses and resets',
          (tester) async {
        await openApp(tester);

        await tester.tap(find.text('Start'));
        await tester.pump();

        await tester.pump(const Duration(seconds: 1));

        expect(find.text('0h 10m / 8h'), findsOneWidget);

        await tester.tap(find.text('Pause'));
        await tester.pump();

        await tester.pump(const Duration(seconds: 2));

        expect(find.text('0h 10m / 8h'), findsOneWidget);

        await tester.tap(find.text('Reset'));
        await tester.pump();

        expect(find.text('0h 0m / 8h'), findsOneWidget);
        expect(find.text('100%'), findsOneWidget);
      });
}