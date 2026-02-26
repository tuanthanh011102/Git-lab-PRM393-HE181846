// main.dart
// Điểm khởi động ứng dụng — chỉ chứa MyApp và cấu hình routes

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1565C0),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
      ),
      // Named routes (Navigation requirement)
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        // MovieDetailScreen dùng Navigator.push + MaterialPageRoute
        // vì cần truyền Movie object — không dùng named route cho detail
      },
    );
  }
}