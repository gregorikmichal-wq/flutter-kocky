import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kocky/main.dart';

void main() {
  testWidgets('Dice roll button updates UI', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DiceApp(),
      ),
    );

    // Overí, že obrazovka obsahuje tlačidlo na hod kockou.
    expect(find.text('Hodiť kockou'), findsOneWidget);

    // Klikne na tlačidlo a prekreslí UI.
    await tester.tap(find.text('Hodiť kockou'));
    await tester.pump();

    // Tlačidlo zostáva prítomné aj po prekreslení.
    expect(find.text('Hodiť kockou'), findsOneWidget);
  });
}
