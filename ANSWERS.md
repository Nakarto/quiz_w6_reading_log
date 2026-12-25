# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: นายพัฒน์ธนิน ปลอดขาว
รหัสนักศึกษา: 67113514
ค่าของฉัน (จาก lib/config.dart): minTitle = 4 · maxPages = 400

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (ไฟล์:บรรทัด): `lib/validators.dart:5-12`

```dart
String? validateTitle(String? v) {
  final title = (v ?? '').trim();
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}
```

- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"abc"` (3 ตัว) ข้อความ error ที่ขึ้น: `ชื่อต้องยาวอย่างน้อย 4 ตัวอักษร` → screenshots/s2_error.png
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `"  abcd  "` (trim แล้วเหลือ 4 ตัว)
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: บรรทัด 6 ตัดช่องว่างหน้า/หลังทิ้งก่อน แล้วบรรทัด 7-8 ค่อยเช็กจากตัวที่ตัดแล้ว `"  abcd  "` จึงนับได้ 4 ไม่ใช่ 8 และ `"  abc  "` ก็ยังไม่ผ่านเพราะนับได้ 3 ตอนบันทึกก็ trim อีกครั้งที่ `lib/screens/add_screen.dart:30` ชื่อที่เก็บจึงไม่มีช่องว่างติดไป

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด): `lib/screens/home_screen.dart:35` คือ `setState(() => book.finished = true);`
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยนเป็น `book.finished = true;` ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม:
  - สิ่งที่เห็น: มี 2 เล่ม กด "อ่านจบแล้ว" ที่ Flutter Cookbook แล้วกลับมา Home แต่จอเหมือนเดิม ชื่อไม่ขีดฆ่า ไอคอนยังเป็นรูปหนังสือ ตัวนับยังเป็น 0/2 พอเพิ่มเล่มใหม่อีกเล่ม แถวนั้นถึงขีดฆ่าและตัวนับขึ้นเป็น 1/3
  - เพราะอะไร: ค่า `finished` เปลี่ยนเป็น true แล้ว แต่ไม่มีใครบอก Flutter ให้เรียก `build` ของ Home ใหม่ จอจึงค้างของเดิม ส่วนตอนเพิ่มเล่มใหม่ setState ที่บรรทัด 26 ทำให้ `build` ทำงานอีกรอบ เลยอ่านค่าที่เปลี่ยนไว้แล้วมาแสดง
- (ใส่ setState กลับคืนก่อนส่ง) ใส่กลับแล้ว

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (ไฟล์:บรรทัด): `lib/screens/home_screen.dart:20-27` (รอที่ `await` บรรทัด 21)

```dart
  Future<void> _openAdd() async {
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || book == null) return;
    setState(() => _books.add(book));
  }
```

- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ได้ `null` เพราะ Back ปิดหน้าโดยไม่ได้ส่งค่ากลับ ต่างจากปุ่มบันทึกที่ส่ง `book` กลับที่ `lib/screens/add_screen.dart:33` คนจัดการคือ `lib/screens/home_screen.dart:25` เจอ `book == null` ก็ return เลย ไม่ไปถึงบรรทัด 26 จึงไม่มีอะไรถูกเพิ่ม
- ทำไมต้องตรวจ mounted หลัง await: ระหว่างรอผลอาจใช้เวลานาน และ Home อาจถูกเอาออกจากจอไปแล้ว ถ้าเรียก setState กับ State ที่ dispose แล้วจะเกิด error จึงเช็ก `mounted` ก่อนว่า Home ยังอยู่

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (ไฟล์:บรรทัด): ส่ง `Book` ของแถวที่แตะ ผ่าน constructor `DetailScreen(book: book)` ที่ `lib/screens/home_screen.dart:32` ฝั่ง Detail รับที่ `lib/screens/detail_screen.dart:8`
- DetailScreen ส่งอะไรกลับ (ไฟล์:บรรทัด): ปุ่ม "อ่านจบแล้ว" ส่ง `true` กลับด้วย `Navigator.pop(context, true)` ที่ `lib/screens/detail_screen.dart:24` ถ้ากด Back จะได้ `null` และ `lib/screens/home_screen.dart:34` จะ return โดยไม่เปลี่ยนอะไร
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: อยู่ที่ `_books` ใน `_HomeScreenState` (`lib/screens/home_screen.dart:18`) ที่เดียว เพราะ Home เป็นหน้าที่แสดงรายการและตัวนับ ส่วน AddScreen ถูกสร้างใหม่ทุกครั้งที่เปิดและถูกทิ้งตอนปิด ถ้าเก็บ list ไว้ที่นั่นรายการจะหายไปพร้อมหน้า
- controller ถูก dispose ที่ไหน (ไฟล์:บรรทัด): ใน `dispose()` ของ `_AddScreenState` คือ `lib/screens/add_screen.dart:22` (`_titleController`) และ `lib/screens/add_screen.dart:23` (`_pagesController`)

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ใช้ Claude Code (Claude Opus 5.6) ช่วยเขียนโค้ด P1–P6 และเทสต์ ถ่ายภาพหน้าจอ s1–s4 จากแอปที่รันบน Chrome ทดลองลบ setState ในข้อ A2 ร่างคำตอบ A1–A4 และทำไฟล์ zip โดยเริ่มจากโค้ด starter ของอาจารย์
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ: ให้ Claude Code รันเทสต์ทั้ง 18 ข้อ (ผ่านหมด) และเทียบเลขบรรทัดที่อ้างใน A1–A4 กับโค้ดที่ส่ง
