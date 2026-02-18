import 'package:flutter/material.dart';
import '../main_layout.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  // ฟังก์ชันหน่วงเวลา 2.5 วินาที แล้วพาไปหน้าหลัก
  _navigateToHome() async {
    await Future.delayed(const Duration(milliseconds: 2500));

    // เช็กว่าถ้า Widget นี้ยังอยู่บนหน้าจอ (ไม่โดนปิดไปก่อน) ถึงจะเปลี่ยนหน้า
    if (mounted) {
      // ใช้ pushReplacement เพื่อพาไปหน้า MainLayout
      // (เวลากดปุ่ม Back บนมือถือ จะได้ไม่ย้อนกลับมาหน้า Splash Screen อีก)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainLayout()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange, // สีพื้นหลังของ Splash Screen
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- 1. โลโก้แอป ---
            // อนาคตถ้าน้องชายทำอนิเมชัน Lottie โลโก้แอป ก็เอา Lottie.asset มาใส่แทน Container นี้ได้เลยครับ
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(
                Icons.restaurant, // ใช้ไอคอนช้อนส้อมไปก่อน
                size: 80,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 32),

            // --- 2. ชื่อแอป ---
            const Text(
              'GachaBite',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2, // เพิ่มระยะห่างตัวอักษรให้ดูพรีเมียม
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'สุ่ม แดก ล่า บุฟเฟต์',
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            const SizedBox(height: 50),

            // --- 3. วงล้อโหลดดิ้ง ---
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
