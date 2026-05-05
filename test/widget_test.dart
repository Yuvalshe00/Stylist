import 'package:flutter_test/flutter_test.dart';

import 'package:ai_phone_stylist/main.dart';

void main() {
  testWidgets('boots into AI Phone Stylist onboarding', (tester) async {
    await tester.pumpWidget(const StylistApp());

    expect(find.text('AI Phone\nStylist'), findsOneWidget);
    expect(find.text('Design your iPhone in seconds'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
