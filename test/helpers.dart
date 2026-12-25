import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Adds a book through the UI, starting from Home.
Future<void> addBook(WidgetTester t, String title, int pages) async {
  await t.tap(find.byType(FloatingActionButton));
  await t.pumpAndSettle();
  await t.enterText(find.byType(TextFormField).first, title);
  await t.enterText(find.byType(TextFormField).last, '$pages');
  await t.tap(find.text('บันทึก'));
  await t.pumpAndSettle();
}
