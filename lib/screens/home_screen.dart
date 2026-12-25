import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home: shows the reading log.
/// Home is the only owner of the book list; Add and Detail just pop results.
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

  Future<void> _openDetail(Book book) async {
    final finished = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted || finished != true) return;
    setState(() => book.finished = true);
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
                    itemBuilder: (_, i) => _BookRow(
                      book: _books[i],
                      onTap: () => _openDetail(_books[i]),
                    ),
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
  const _BookRow({required this.book, required this.onTap});

  final Book book;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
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
                style: TextStyle(
                  decoration: book.finished ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Icon(book.finished ? Icons.check_circle : Icons.menu_book),
          ],
        ),
      ),
    );
  }
}
