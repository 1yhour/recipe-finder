import 'package:first_mobile_app/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Home screen renders smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(MyApp(prefs: prefs));

    expect(find.text('Home Screen'), findsOneWidget);
    expect(find.textContaining('Welcome to the Home Screen!'), findsOneWidget);
  });
}
