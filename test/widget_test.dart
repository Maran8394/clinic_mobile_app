import 'package:flutter_test/flutter_test.dart';

import 'package:clinic_mobile_app/app.dart';

void main() {
  testWidgets('renders onboarding screen', (tester) async {
    await tester.pumpWidget(const ClinicMobileApp());

    expect(find.text('Q-Urus Mobile'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
