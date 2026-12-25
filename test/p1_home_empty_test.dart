import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/main.dart';

void main() {
  testWidgets('empty list shows the hint text', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    expect(find.text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'), findsOneWidget);
  });
}
