// Basic Flutter widget test for Dokani app.

import 'package:dokani_t3lm/app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Splash screen loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify splash screen content exists
    expect(find.text('Dokani'), findsOneWidget);
  });
}
