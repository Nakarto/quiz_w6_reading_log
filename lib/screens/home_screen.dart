import 'package:material_ui/material_ui.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';

/// Home: shows the reading log.
/// TODO(P3) each row is a Row (not ListTile): CircleAvatar(pages) · title · status icon
///          counter "อ่านจบ m/n เล่ม" · a very long title must not overflow
/// TODO(P5) tapping a row opens DetailScreen(book: ...) and waits for true
/// TODO(P6) decide where the list lives
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = [];

  Future<void> _openAdd() async {
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || book == null) return;
    setState(() => _books.add(book));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: _books.isEmpty
          ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
          : ListView.builder(
              itemCount: _books.length,
              itemBuilder: (_, i) => Text(_books[i].title),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
