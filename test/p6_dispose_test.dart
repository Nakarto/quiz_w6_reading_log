import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/main.dart';

void main() {
  testWidgets('leaving Add disposes both controllers', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await t.tap(find.byType(FloatingActionButton));
    await t.pumpAndSettle();
    final controllers = t
        .widgetList<TextFormField>(find.byType(TextFormField))
        .map((f) => f.controller!)
        .toList();
    expect(controllers, hasLength(2));

    await t.pageBack();
    await t.pumpAndSettle();
    // A disposed ChangeNotifier refuses new listeners in debug mode.
    for (final c in controllers) {
      expect(() => c.addListener(() {}), throwsFlutterError);
    }
  });
}
