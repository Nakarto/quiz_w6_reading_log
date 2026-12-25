import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quiz_w6_reading_log/config.dart';
import 'package:quiz_w6_reading_log/screens/add_screen.dart';
import 'package:quiz_w6_reading_log/validators.dart';

void main() {
  final tooShort = 'a' * (minTitle - 1);
  final justEnough = 'a' * minTitle;

  test('title: rejects missing, blank and too short after trim', () {
    for (final v in [null, '', '      ', tooShort, '   $tooShort   ']) {
      expect(validateTitle(v), isNotNull, reason: '"$v"');
    }
  });

  test('title: accepts minTitle characters, with or without spaces', () {
    expect(validateTitle(justEnough), isNull);
    expect(validateTitle('  $justEnough  '), isNull);
  });

  test('pages: rejects non-integers and values outside 1..maxPages', () {
    for (final v in [null, '', 'abc', '1.5', '0', '-1', '${maxPages + 1}']) {
      expect(validatePages(v), isNotNull, reason: '"$v"');
    }
  });

  test('pages: accepts both ends of the range', () {
    expect(validatePages('1'), isNull);
    expect(validatePages(' $maxPages '), isNull);
  });

  testWidgets('Save shows an error under each invalid field', (t) async {
    await t.pumpWidget(const MaterialApp(home: AddScreen()));
    expect(find.byType(TextFormField), findsNWidgets(2));
    await t.enterText(find.byType(TextFormField).first, tooShort);
    await t.enterText(find.byType(TextFormField).last, '${maxPages + 1}');
    await t.tap(find.text('บันทึก'));
    await t.pump();
    expect(find.text(validateTitle(tooShort)!), findsOneWidget);
    expect(find.text(validatePages('${maxPages + 1}')!), findsOneWidget);
  });
}
