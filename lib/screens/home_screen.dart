import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';

/// Home: shows the reading log.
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
    final finishedCount = _books.where((b) => b.finished).length;
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Text('อ่านจบ $finishedCount/${_books.length} เล่ม'),
          Expanded(
            child: _books.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                : ListView.builder(
                    itemCount: _books.length,
                    itemBuilder: (_, i) => _BookRow(book: _books[i]),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _BookRow extends StatelessWidget {
  const _BookRow({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          CircleAvatar(child: Text('${book.pages}')),
          const SizedBox(width: 12),
          // Expanded gives the title only the space left over, so a long one
          // wraps instead of pushing the icon off the screen.
          Expanded(
            child: Text(
              book.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.menu_book),
        ],
      ),
    );
  }
}
