import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:infra_pitch/deck/infra_pitch_deck.dart';
import 'package:flutter_deck/flutter_deck.dart';

import 'package:infra_pitch/deck/slides/01_cover.dart';
import 'package:infra_pitch/deck/slides/06_roadmap_overview.dart';
import 'package:infra_pitch/deck/slides/10_discovery_catalog_walkthrough.dart';
import 'package:infra_pitch/deck/slides/12_risks_guardrails.dart';
import 'package:infra_pitch/deck/slides/15_call_to_action.dart';

void main() {
  testWidgets('InfraPitchApp builds FlutterDeck with expected slides', (
    WidgetTester tester,
  ) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final view = tester.view;
    view.physicalSize = const Size(1920, 1080);
    view.devicePixelRatio = 1.0;
    addTearDown(view.resetPhysicalSize);
    addTearDown(view.resetDevicePixelRatio);

    await tester.pumpWidget(const InfraPitchApp());
    await tester.pumpAndSettle();

    final deckFinder = find.byType(FlutterDeckApp);
    expect(deckFinder, findsOneWidget);

    final deck = tester.widget<FlutterDeckApp>(deckFinder);
    expect(deck.slides.length, 15);
    expect(deck.slides.first, isA<CoverSlide>());
    expect(deck.slides[5], isA<RoadmapOverviewSlide>());
    expect(deck.slides[9], isA<DiscoveryCatalogWalkthroughSlide>());
    expect(deck.slides[11], isA<RisksGuardrailsSlide>());
    expect(deck.slides.last, isA<CallToActionSlide>());
  });
}
