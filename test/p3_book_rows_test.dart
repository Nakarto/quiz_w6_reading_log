import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/main.dart';

import 'helpers.dart';

void main() {
  testWidgets('counter starts at 0/0 and counts added books', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);
    await addBook(t, 'Clean Code', 120);
    await addBook(t, 'Flutter in Action', 280);
    expect(find.text('อ่านจบ 0/2 เล่ม'), findsOneWidget);
  });

  testWidgets('a row has pages in a CircleAvatar, title and icon', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await addBook(t, 'Clean Code', 120);
    final row = find.ancestor(
      of: find.text('Clean Code'),
      matching: find.byType(Row),
    );
    expect(row, findsOneWidget);
    expect(
      find.descendant(
        of: row,
        matching: find.widgetWithText(CircleAvatar, '120'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(of: row, matching: find.byIcon(Icons.menu_book)),
      findsOneWidget,
    );
    expect(find.byType(ListTile), findsNothing);
  });

  testWidgets('a very long title keeps the icon on a narrow screen', (t) async {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const ReadingLogApp());
    await addBook(t, 'หนังสือชื่อยาวมาก ' * 12, 96);
    expect(t.takeException(), isNull);
    expect(t.getRect(find.byIcon(Icons.menu_book)).right, lessThanOrEqualTo(320));
  });
}
