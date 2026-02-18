import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gacha_bite/views/splash/splash_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/main_layout.dart';

void main() {
  runApp(const ProviderScope(child: GachaBiteApp()));
}

class GachaBiteApp extends StatelessWidget {
  const GachaBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.kanitTextTheme(Theme.of(context).textTheme);

    return MaterialApp(
      title: 'GachaBite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          background: const Color(0xFFF8F9FA),
        ),
        textTheme: textTheme,
        useMaterial3: true,
      ),
      // เปลี่ยนจาก const MainLayout() เป็นหน้า Splash Screen ของเราครับ
      home: const SplashScreen(),
    );
  }
}
