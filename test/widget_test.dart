import 'package:flutter_test/flutter_test.dart';

import 'package:hadirmok_app/main.dart';

void main() {
  testWidgets('shows splash branding', (WidgetTester tester) async {
    await tester.pumpWidget(const HadirMokApp());

    expect(find.text('Hadirmok'), findsOneWidget);
    expect(find.text('ENTERPRISE HRIS'), findsOneWidget);
  });
}
