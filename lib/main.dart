import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';

void main() => runApp(const ReadingLogApp());

class ReadingLogApp extends StatelessWidget {
  const ReadingLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reading log',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const HomeScreen(),
    );
  }
}
