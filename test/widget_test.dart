// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:pakwang/main.dart';

void main() {
  testWidgets('Calculator Smoke Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CalculatorApp());

    // Verify that the initial display is empty.
    expect(find.text(''), findsWidgets);
    expect(find.text('0'), findsNothing);

    // Tap '1' button.
    await tester.tap(find.text('1'));
    await tester.pump();

    // Verify the expression shows '1'.
    expect(find.text('1'), findsOneWidget);

    // Tap '+' button.
    await tester.tap(find.text('+'));
    await tester.pump();

    // Verify the expression shows '1+'.
    expect(find.text('1+'), findsOneWidget);
  });
}
