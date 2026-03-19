import 'package:flutter/material.dart';
import 'dart:async';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int _secondsRemaining = 10;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Khởi động bộ đếm ngược
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_secondsRemaining > 0) {
            _secondsRemaining--;
          } else {
            _timer?.cancel();
            _navigateToLogin();
          }
        });
      }
    });
  }

  void _navigateToLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Màu xanh dương đậm bạn yêu cầu
    const Color customBlue = Color.fromARGB(255, 0, 20, 148);

    return Scaffold(
      backgroundColor: customBlue, // Áp dụng màu nền
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 3),

            // Phần 1: Tiêu đề (Màu trắng)
            const Text(
              'APP MANAGER',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white, // Màu trắng
                letterSpacing: 2,
              ),
            ),
            const Text(
              'Lập trình di động nâng cao',
              style: TextStyle(
                color: Colors.white70,
                fontStyle: FontStyle.italic,
              ), // Màu trắng mờ
            ),

            const Spacer(flex: 1),

            // Phần 2: Thành viên (Tên màu cam, khung trắng mờ)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: [
                  _buildMemberCard('Nguyễn Đoàn Trường Vĩ'),
                  const SizedBox(height: 12),
                  _buildMemberCard('Đào Nguyễn Nhật Anh'),
                ],
              ),
            ),

            const Spacer(flex: 2),

            // Phần 3: Bộ đếm (Màu trắng)
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                Colors.white,
              ), // Spinner trắng
            ),
            const SizedBox(height: 20),
            Text(
              'Chuyển trang sau: $_secondsRemaining giây',
              style: const TextStyle(
                color: Colors.white, // Màu trắng
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  // Widget thẻ thành viên tùy chỉnh
  Widget _buildMemberCard(String name) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1), // Nền thẻ trắng mờ nhẹ
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24), // Viền trắng mờ
      ),
      child: Text(
        name,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color.fromARGB(255, 231, 165, 67), // Tên thành viên MÀU CAM
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
