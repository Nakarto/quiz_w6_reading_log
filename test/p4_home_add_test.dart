import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quiz_w6_reading_log/main.dart';
import 'package:quiz_w6_reading_log/screens/add_screen.dart';

const emptyHint = 'ยังไม่มีหนังสือ กด + เพื่อเพิ่ม';

Future<void> openAdd(WidgetTester t) async {
  await t.pumpWidget(const ReadingLogApp());
  await t.tap(find.byType(FloatingActionButton));
  await t.pumpAndSettle();
}

void main() {
  testWidgets('FAB opens Add', (t) async {
    await openAdd(t);
    expect(find.byType(AddScreen), findsOneWidget);
  });

  testWidgets('a saved book appears on Home with a trimmed title', (t) async {
    await openAdd(t);
    await t.enterText(find.byType(TextFormField).first, '  Clean Code  ');
    await t.enterText(find.byType(TextFormField).last, '120');
    await t.tap(find.text('บันทึก'));
    await t.pumpAndSettle();
    expect(find.byType(AddScreen), findsNothing);
    expect(find.text('Clean Code'), findsOneWidget);
    expect(find.text(emptyHint), findsNothing);
  });

  testWidgets('Save with invalid input stays on Add', (t) async {
    await openAdd(t);
    await t.tap(find.text('บันทึก'));
    await t.pumpAndSettle();
    expect(find.byType(AddScreen), findsOneWidget);
  });

  testWidgets('Back from Add adds nothing', (t) async {
    await openAdd(t);
    await t.enterText(find.byType(TextFormField).first, 'Clean Code');
    await t.enterText(find.byType(TextFormField).last, '120');
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('Clean Code'), findsNothing);
    expect(find.text(emptyHint), findsOneWidget);
  });
}
