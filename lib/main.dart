// File: lib/main.dart
import 'package:flutter/material.dart';
import 'splash_screen.dart'; // Import trang giới thiệu chúng ta vừa tạo

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Manager Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false, // Ẩn cái băng rôn "Debug" màu đỏ
      // === QUAN TRỌNG: Chỉ định trang đầu tiên là SplashScreen ===
      home: const SplashScreen(),
    );
  }
}
