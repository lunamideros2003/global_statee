import 'package:flutter_test/flutter_test.dart';

import 'package:global_state/main.dart';

void main() {
  testWidgets('Shows login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('Login'), findsOneWidget);
  });
}
