import 'package:flutter_test/flutter_test.dart';
import 'package:pizza_store/pages/pizzaData.dart/displayPizza.dart';


void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(PizzaListWidget());


  });
}
