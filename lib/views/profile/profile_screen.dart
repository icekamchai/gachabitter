import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart'; // <--- 1. อย่าลืม Import ตัวนี้!

import '../../providers/pet_provider.dart';
import '../../providers/history_provider.dart';
import '../../core/localization_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petStats = ref.watch(petProvider);
    final visitedShops = ref.watch(historyProvider);
    final totalVisited = visitedShops.length;

    String userTitleKey = 'title_1';
    Color titleColor = Colors.green;
    if (totalVisited >= 10) {
      userTitleKey = 'title_3';
      titleColor = Colors.amber.shade700;
    } else if (totalVisited >= 5) {
      userTitleKey = 'title_2';
      titleColor = Colors.deepOrange;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(tr(ref, 'profile_title')),
        centerTitle: true,
        backgroundColor: Colors.blue.shade100,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- ส่วนที่ 1: โปรไฟล์และฉายา ---
            Container(
              width: double.infinity,
              color: Colors.blue.shade100,
              padding: const EdgeInsets.only(bottom: 30, top: 20),
              child: Column(
                children: [
                  const CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, size: 60, color: Colors.blue),
                      )
                      // 🌟 แอนิเมชันเด้งรูปโปรไฟล์
                      .animate()
                      .scale(duration: 500.ms, curve: Curves.easeOutBack)
                      .fadeIn(),

                  const SizedBox(height: 16),
                  Text(
                        tr(ref, 'profile_guest'),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                      .animate()
                      .fadeIn(delay: 200.ms)
                      .slideY(begin: -0.2), // ค่อยๆ สไลด์ลงมา

                  const SizedBox(height: 8),
                  Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: titleColor, width: 2),
                        ),
                        child: Text(
                          tr(ref, userTitleKey),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: titleColor,
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(delay: 400.ms)
                      .scale(), // ป้ายฉายาเด้งตามมา
                ],
              ),
            ),

            // --- ส่วนที่ 2: สถิติการเล่นเกม ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(ref, 'profile_stats'),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      // 🌟 เรียกใช้การ์ดสถิติแบบตัวเลขวิ่ง (ส่งค่าตัวเลขเพียวๆ เข้าไป)
                      _buildStatCard(
                        context,
                        title: tr(ref, 'profile_stat_shops'),
                        targetValue: totalVisited, // ส่งตัวเลขเข้าไป
                        icon: Icons.storefront,
                        color: Colors.orange,
                        delay: 100, // ดีเลย์ให้โผล่มาเป็นลำดับแรก
                      ),
                      const SizedBox(width: 16),
                      _buildStatCard(
                        context,
                        title: tr(ref, 'profile_stat_level'),
                        targetValue: petStats.level,
                        prefix: 'Lv. ', // เติมคำนำหน้าให้เลเวล
                        icon: Icons.pets,
                        color: Colors.green,
                        delay: 300, // ดีเลย์ให้โผล่ตามมาทีหลังนิดนึง
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // --- ส่วนที่ 3: เมนูตั้งค่า ---
                  Text(
                    tr(ref, 'profile_settings'),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                        child: Column(
                          children: [
                            ListTile(
                              leading: const Icon(Icons.language),
                              title: Text(tr(ref, 'language_setting')),
                              trailing: SegmentedButton<String>(
                                segments: const [
                                  ButtonSegment(value: 'en', label: Text('EN')),
                                  ButtonSegment(value: 'th', label: Text('TH')),
                                ],
                                selected: {ref.watch(languageProvider)},
                                onSelectionChanged: (newSelection) =>
                                    ref.read(languageProvider.notifier).state =
                                        newSelection.first,
                              ),
                            ),
                            const Divider(height: 1),
                            ListTile(
                              leading: const Icon(Icons.edit),
                              title: Text(tr(ref, 'profile_edit_name')),
                              trailing: const Icon(Icons.chevron_right),
                            ),
                            const Divider(height: 1),
                            ListTile(
                              leading: const Icon(Icons.volume_up),
                              title: Text(tr(ref, 'profile_sound')),
                              trailing: Switch(
                                value: true,
                                onChanged: (val) {},
                              ),
                            ),
                            const Divider(height: 1),
                            ListTile(
                              leading: const Icon(Icons.info_outline),
                              title: Text(tr(ref, 'profile_about')),
                              trailing: const Icon(Icons.chevron_right),
                            ),
                          ],
                        ),
                      )
                      // 🌟 แอนิเมชันให้กล่องตั้งค่าสไลด์ขึ้นมา
                      .animate()
                      .fadeIn(delay: 500.ms)
                      .slideY(begin: 0.2, curve: Curves.easeOutQuad),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🌟 อัปเกรด Helper Widget สำหรับสร้างการ์ดสถิติให้มีตัวเลขวิ่ง
  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required int targetValue,
    String prefix = '',
    required IconData icon,
    required Color color,
    required int delay, // รับค่าดีเลย์เพื่อทำ Staggered Animation
  }) {
    return Expanded(
      child:
          Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: color.withOpacity(0.5), width: 2),
                ),
                child: Column(
                  children: [
                    Icon(icon, size: 40, color: color),
                    const SizedBox(height: 8),

                    // 🌟 พระเอกของเรา: TweenAnimationBuilder สำหรับทำตัวเลขวิ่งจาก 0 -> ค่าจริง
                    TweenAnimationBuilder<int>(
                      tween: IntTween(
                        begin: 0,
                        end: targetValue,
                      ), // วิ่งจาก 0 ไปเป้าหมาย
                      duration: const Duration(
                        milliseconds: 1500,
                      ), // ใช้เวลาวิ่ง 1.5 วินาที
                      curve: Curves
                          .easeOutCubic, // ช่วงท้ายตัวเลขจะวิ่งช้าลงให้ดูสมจริง
                      builder: (context, value, child) {
                        return Text(
                          '$prefix$value', // เอาคำนำหน้ามาต่อกับตัวเลขที่กำลังวิ่ง
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 4),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
              // 🌟 แอนิเมชันของการ์ดทั้งใบ ให้สไลด์และเฟดเข้ามาตามดีเลย์ที่ตั้งไว้
              .animate(delay: delay.ms)
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.2, curve: Curves.easeOutQuad),
    );
  }
}
