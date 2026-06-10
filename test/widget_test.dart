import 'package:flutter_test/flutter_test.dart';
import 'package:amm_laboratorio_12/main.dart';

void main() {
  testWidgets('Netflix app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const NetflixApp());
    expect(find.text('NETFLIX'), findsOneWidget);
  });
}
