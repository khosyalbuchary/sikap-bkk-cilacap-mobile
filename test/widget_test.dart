import 'package:flutter_test/flutter_test.dart';
import 'package:bkk_cilacap_mobile/main.dart';

void main() {
  testWidgets('Initial screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const BkkCilacapApp());
    expect(find.textContaining('BKK Cilacap'), findsOneWidget);
  });
}
