import 'package:flutter_test/flutter_test.dart';
import 'package:blackliveryrider/main.dart';
import 'package:blackliveryrider/presentation/pages/onboarding_screen.dart';

void main() {
  testWidgets('Onboarding screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the OnboardingScreen is present.
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Welcome to'), findsOneWidget);
  });
}