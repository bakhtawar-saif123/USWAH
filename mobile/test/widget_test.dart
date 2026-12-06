import 'package:flutter_test/flutter_test.dart';

import 'package:uswah_app/main.dart';
import 'package:uswah_app/screens/splash_screen.dart';
import 'package:uswah_app/screens/welcome_screen.dart';

void main() {
  testWidgets('App starts on splash, then moves to welcome', (tester) async {
    await tester.pumpWidget(const UswahApp());
    expect(find.byType(SplashScreen), findsOneWidget);

    // The splash screen waits 2 seconds before navigating.
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(WelcomeScreen), findsOneWidget);
  });
}
