// File: lib/login_screen.dart
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Manager Login',
          style: TextStyle(
            color: Colors.white, // <--- Đổi màu chữ ở đây
            fontWeight: FontWeight.bold, // Thêm đậm cho đẹp
          ),
        ),
        centerTitle: true, // Căn giữa tiêu đề (tùy chọn)
        backgroundColor: const Color.fromARGB(255, 0, 20, 148),
        // Nếu bạn muốn đổi màu icon nút back (nếu có) thành trắng:
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0), // Cách lề 20px
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.admin_panel_settings,
              size: 80,
              color: Color.fromARGB(255, 0, 20, 148),
            ), // Biểu tượng admin
            const SizedBox(height: 20),
            const Text(
              'Hệ thống Quản lý',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            // Ô nhập liệu Username
            const TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                labelText: 'Username hoặc Email',
                border: OutlineInputBorder(), // Khung viền
              ),
            ),
            const SizedBox(height: 15),
            // Ô nhập liệu Password (obscureText: Ẩn ký tự)
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock),
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            // Nút bấm Login
            ElevatedButton(
              onPressed: () {
                // Chúng ta chỉ làm giao diện nên tạm thời chưa viết code logic
                print('Manager đã nhấn nút Đăng nhập!');
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: const Color.fromARGB(255, 0, 20, 148),
                foregroundColor: Colors.white,
              ),
              child: const Text('ĐĂNG NHẬP', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
