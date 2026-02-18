import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gacha_bite/core/localization_provider.dart';
import 'package:gacha_bite/views/gacha/gacha_screen.dart';
import 'package:gacha_bite/views/map/map_screen.dart';
import 'package:gacha_bite/views/pokedex/pokedex_screen.dart';
import 'package:gacha_bite/views/profile/profile_screen.dart';
import '../providers/navigation_provider.dart';
import 'home/home_screen.dart'; // อย่าลืม Import หน้านี้นะครับ

class MainLayout extends ConsumerWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottomNavIndexProvider);

    // ✅ จุดที่ 1: พื้นที่แสดงผลตรงกลางจอ (เอา HomeScreen มาใส่ตรงนี้!)
    final List<Widget> pages = [
      const HomeScreen(), // Index 0
      const GachaScreen(), // <--- เปลี่ยน Index 1 เป็นอันนี้
      const MapScreen(),
      const PokedexScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[currentIndex], // ดึงหน้าจาก List ด้านบนมาแสดงตรงกลางจอ

      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          ref.read(bottomNavIndexProvider.notifier).state = index;
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.pets),
            label: tr(ref, 'nav_home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.casino),
            label: tr(ref, 'nav_gacha'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.map_outlined),
            label: tr(ref, 'nav_map'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book),
            label: tr(ref, 'nav_pokedex'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: tr(ref, 'nav_profile'),
          ),
        ],
      ),
    );
  }

  // Helper สำหรับสร้างหน้าชั่วคราว
  Widget _buildPlaceholderPage(String title) {
    return Center(
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}
