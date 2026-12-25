import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/main.dart';
import 'package:quiz_w6_reading_log/screens/detail_screen.dart';

import 'helpers.dart';

/// Home with two books, then opens the Detail of the second one.
Future<void> openSecondBook(WidgetTester t) async {
  await t.pumpWidget(const ReadingLogApp());
  await addBook(t, 'Clean Code', 120);
  await addBook(t, 'Flutter in Action', 280);
  await t.tap(find.text('Flutter in Action'));
  await t.pumpAndSettle();
}

TextDecoration? decorationOf(WidgetTester t, String title) =>
    t.widget<Text>(find.text(title)).style?.decoration;

void main() {
  testWidgets('tapping a row opens the Detail of that book', (t) async {
    await openSecondBook(t);
    expect(find.byType(DetailScreen), findsOneWidget);
    expect(find.text('Flutter in Action'), findsOneWidget);
    expect(find.textContaining('280'), findsOneWidget);
    expect(find.text('Clean Code'), findsNothing);
  });

  testWidgets('finishing updates only that row and the counter', (t) async {
    await openSecondBook(t);
    await t.tap(find.text('อ่านจบแล้ว'));
    await t.pumpAndSettle();
    expect(find.byType(DetailScreen), findsNothing);
    expect(find.text('อ่านจบ 1/2 เล่ม'), findsOneWidget);
    expect(decorationOf(t, 'Flutter in Action'), TextDecoration.lineThrough);
    expect(decorationOf(t, 'Clean Code'), isNot(TextDecoration.lineThrough));
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.byIcon(Icons.menu_book), findsOneWidget);
  });

  testWidgets('Back from Detail changes nothing', (t) async {
    await openSecondBook(t);
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 0/2 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsNothing);
  });
}
