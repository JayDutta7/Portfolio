import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jayajit_portfolio/main.dart';
import 'package:jayajit_portfolio/data/profile_data.dart';
import 'package:jayajit_portfolio/presentation/widgets/common/device_mockup.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  testWidgets('Portfolio renders immediately with hero name, headline, and download resume button', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: PortfolioApp(),
      ),
    );

    // Verify immediate render without lengthy pre-loaders
    await tester.pump();

    // Verify Hero Name
    expect(find.textContaining(ProfileData.name.toUpperCase()), findsWidgets);

    // Verify Hero Headline stating mobile developer tech stack (Android, Kotlin, Flutter)
    expect(find.textContaining('Android'), findsWidgets);
    expect(find.textContaining('Kotlin'), findsWidgets);
    expect(find.textContaining('Flutter'), findsWidgets);

    // Verify Prominent CTA buttons
    expect(find.text('Download Resume (PDF)'), findsWidgets);
    expect(find.text('View Case Studies'), findsWidgets);
  });

  testWidgets('Projects section renders device mockups and mobile tech tags (Retrofit, Room, RxJava)', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: PortfolioApp(),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Verify DeviceMockup widgets are rendered
    expect(find.byType(DeviceMockup), findsWidgets);

    // Verify modern mobile architecture UI tags are rendered
    expect(find.text('Retrofit'), findsWidgets);
    expect(find.text('Room DB'), findsWidgets);
    expect(find.text('RxJava'), findsWidgets);
    expect(find.text('Jetpack Compose'), findsWidgets);

    // Verify updated GenAI & On-Device ML skillset and Personal R&D Projects section
    expect(find.text('GENERATIVE AI & ON-DEVICE ML'), findsOneWidget);
    expect(find.text('Gemini API'), findsWidgets);
    expect(find.text('PERSONAL R&D PROJECTS'), findsOneWidget);
    expect(find.text('SiInterview'), findsOneWidget);
    expect(find.text('Smart Doc Scanner'), findsOneWidget);
    expect(find.text('Odometer Scanner'), findsOneWidget);
    expect(find.text('Personal Portfolio'), findsOneWidget);
  });

  testWidgets('Mobile viewport renders without overflow or horizontal scroll clipping', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      const ProviderScope(
        child: PortfolioApp(),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Verify hero headline and button on mobile screen
    expect(find.text('Download Resume (PDF)'), findsWidgets);
    expect(find.textContaining('Android'), findsWidgets);
  });

  testWidgets('Mobile menu opens, displays nav items, and navigates without overflow', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      const ProviderScope(
        child: PortfolioApp(),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Find the mobile menu icon button
    final menuButton = find.byIcon(Icons.menu_rounded);
    expect(menuButton, findsOneWidget);

    // Tap the menu button to open the mobile bottom sheet
    await tester.tap(menuButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Verify items in mobile sheet
    expect(find.widgetWithText(ListTile, 'HOME'), findsOneWidget);
    expect(find.widgetWithText(ListTile, 'WORK'), findsOneWidget);
    expect(find.widgetWithText(ListTile, 'EXPERIENCE'), findsOneWidget);

    // Tap on WORK
    await tester.tap(find.widgetWithText(ListTile, 'WORK'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
  });
}