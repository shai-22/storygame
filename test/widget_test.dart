import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storygame/screens/interaction_barrier.dart';

void main() {
  testWidgets('Boot screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: InteractionBarrier(),
    ));

    expect(find.text('PRESS TO BOOT SYSTEM'), findsOneWidget);
  });
}
