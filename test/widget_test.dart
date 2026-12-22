import 'package:flutter_test/flutter_test.dart';
import 'package:route/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    expect(find.text('Aplikasi Biodata'), findsOneWidget);
    await tester.pumpAndSettle(Duration(seconds: 3));
  });
}
