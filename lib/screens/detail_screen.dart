import 'package:flutter/material.dart';

import '../models/book.dart';

/// Detail: shows one book, received from Home through the constructor.
/// The button pops true; Home owns the list, so Home marks the book finished.
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(book.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('จำนวน ${book.pages} หน้า'),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('อ่านจบแล้ว'),
          ),
        ],
      ),
    );
  }
}
