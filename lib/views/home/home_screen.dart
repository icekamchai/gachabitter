import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/pet_provider.dart';
import '../../providers/navigation_provider.dart';
import '../../core/localization_provider.dart'; // <--- เรียกใช้ตัวแปลภาษา

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petStats = ref.watch(petProvider);
    final expPercent = petStats.currentExp / petStats.maxExp;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 350,
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.orange.shade100, width: 2),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.pets,
                        size: 100,
                        color: Colors.orange.shade300,
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          tr(ref, 'home_art_space'), // <--- ใช้ tr()
                          style: const TextStyle(color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Lv. ${petStats.level}',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.deepOrange,
                              ),
                        ),
                        _buildHungerStatus(
                          petStats.hungerLevel,
                          ref,
                        ), // <--- ส่ง ref เข้าไปให้แปลภาษา
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: expPercent,
                        minHeight: 20,
                        backgroundColor: Colors.grey.shade200,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('${petStats.currentExp} / ${petStats.maxExp} EXP'),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: ElevatedButton.icon(
                  onPressed: () =>
                      ref.read(bottomNavIndexProvider.notifier).state = 1,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 16,
                    ),
                  ),
                  icon: const Icon(Icons.casino, size: 28),
                  label: Text(
                    tr(ref, 'home_spin_btn'), // <--- ใช้ tr()
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // รับ ref เพิ่มเข้ามาเพื่อใช้ดึงภาษา
  Widget _buildHungerStatus(double hungerLevel, WidgetRef ref) {
    IconData icon;
    Color color;
    String textKey;

    if (hungerLevel < 0.3) {
      icon = Icons.sentiment_very_dissatisfied;
      color = Colors.red;
      textKey = 'home_hungry_1';
    } else if (hungerLevel < 0.7) {
      icon = Icons.sentiment_neutral;
      color = Colors.orange;
      textKey = 'home_hungry_2';
    } else {
      icon = Icons.sentiment_very_satisfied;
      color = Colors.green;
      textKey = 'home_hungry_3';
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 4),
        Text(
          tr(ref, textKey),
          style: TextStyle(fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
}
