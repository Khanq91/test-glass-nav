// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:glass_nav/main.dart';

void main() {
  testWidgets('Launcher shows the three glass demos', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Liquid Glass\nComparison'), findsOneWidget);
    expect(find.text('OC Liquid Glass'), findsOneWidget);
    expect(find.text('Liquid Glass Renderer'), findsOneWidget);
    expect(find.text('Liquid Glass Widgets'), findsOneWidget);
  });
}
