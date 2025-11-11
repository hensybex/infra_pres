import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:infra_pitch/deck/infra_pitch_deck.dart';

Future<void> _pumpSlideAt(
  WidgetTester tester, {
  required Size size,
  required int slideNumber,
  int step = 99,
}) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final view = tester.view;
  view.physicalSize = size;
  view.devicePixelRatio = 1.0;

  addTearDown(view.resetPhysicalSize);
  addTearDown(view.resetDevicePixelRatio);

  await tester.pumpWidget(const InfraPitchApp());
  await tester.pumpAndSettle();

  final BuildContext deckContext = tester.element(find.byType(FlutterDeck));
  deckContext.flutterDeck
    ..goToSlide(slideNumber)
    ..goToStep(step);

  await tester.pumpAndSettle();

  expect(tester.takeException(), isNull);
}

void main() {
  const variants = <Size>[
    Size(1728, 1117), // MacBook Pro 16‑inch scaled
    Size(1512, 982), // MacBook Pro 14‑inch default
  ];

  for (final size in variants) {
    group('layout @ ${size.width.toInt()}x${size.height.toInt()}', () {
      testWidgets('Slide 02 Why Now fits viewport', (
        WidgetTester tester,
      ) async {
        await _pumpSlideAt(tester, size: size, slideNumber: 2);
      });

      testWidgets('Slide 06 Roadmap Overview fits viewport', (
        WidgetTester tester,
      ) async {
        await _pumpSlideAt(tester, size: size, slideNumber: 6);
      });

      testWidgets('Slide 07 Console Copilot fits viewport', (
        WidgetTester tester,
      ) async {
        await _pumpSlideAt(tester, size: size, slideNumber: 7);
      });

      testWidgets('Slide 08 Partner Hub fits viewport', (
        WidgetTester tester,
      ) async {
        await _pumpSlideAt(tester, size: size, slideNumber: 8);
      });

      testWidgets('Slide 09 Support Modules fits viewport', (
        WidgetTester tester,
      ) async {
        await _pumpSlideAt(tester, size: size, slideNumber: 9);
      });

      testWidgets('Slide 11 Financials fits viewport', (
        WidgetTester tester,
      ) async {
        await _pumpSlideAt(tester, size: size, slideNumber: 11);
      });

      testWidgets('Slide 12 Risks fits viewport', (WidgetTester tester) async {
        await _pumpSlideAt(tester, size: size, slideNumber: 12);
      });

      testWidgets('Slide 13 Operating Model fits viewport', (
        WidgetTester tester,
      ) async {
        await _pumpSlideAt(tester, size: size, slideNumber: 13);
      });
    });
  }
}
