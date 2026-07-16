import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fit_freak/main.dart';

void main() {
  testWidgets('Profile Onboarding Smoke Test', (WidgetTester tester) async {
    // Set a realistic mobile device screen size
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());
    // Advance the clock by 1.5 seconds to bypass the splash screen delay
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    // Verify that our app name and main button are shown.
    expect(find.text('QUICK WORKOUT'), findsOneWidget);
    expect(find.text('Generate Quick Plan'), findsOneWidget);

    await tester.pump();

    // Tap the Generate Quick Plan button
    await tester.tap(find.text('Generate Quick Plan'));
    await tester.pumpAndSettle();

    // Verify we navigated to the WorkoutPlanScreen
    expect(find.text('QUICK WORKOUT PLAN'), findsOneWidget);
    expect(find.text('Quick Workout Details'), findsOneWidget);
    expect(find.text('Goal: General fitness • Beginner'), findsOneWidget);
  });
}
