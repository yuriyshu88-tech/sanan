import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SananApp());
}

class SananApp extends StatelessWidget {
  const SananApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '三案',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFC9A84C),
          surface: Color(0xFF1A1A1A),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFFF0EDE6)),
          bodyLarge: TextStyle(color: Color(0xFFF0EDE6)),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
