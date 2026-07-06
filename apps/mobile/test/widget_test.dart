import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/main.dart';

void main() {
  testWidgets('app boots to splash', (WidgetTester tester) async {
    await tester.pumpWidget(const FinAiApp());

    expect(find.text('FinAI'), findsOneWidget);
  });
}
