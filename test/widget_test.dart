import 'package:first_mobile_app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Recipe app renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeApp());

    expect(find.text('What are we\ncooking today?'), findsOneWidget);
    expect(find.text('Search meals'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
  });
}
