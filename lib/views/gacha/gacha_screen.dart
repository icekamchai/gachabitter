import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart'; // <--- 1. เพิ่ม Import ตัวนี้

import '../../providers/gacha_provider.dart';
import '../../providers/history_provider.dart';
import '../../providers/pet_provider.dart';
import '../../core/localization_provider.dart';

class GachaScreen extends ConsumerWidget {
  const GachaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSpinning = ref.watch(isSpinningProvider);
    final result = ref.watch(gachaResultProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr(ref, 'gacha_title')),
        centerTitle: true,
        backgroundColor: Colors.deepOrange.shade100,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.amber, width: 6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withOpacity(0.5),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: isSpinning
                      ? const CircularProgressIndicator(color: Colors.amber)
                      : Text(
                              result ?? tr(ref, 'gacha_press_spin'),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: result == null ? 28 : 24,
                                fontWeight: FontWeight.bold,
                                color: result == null
                                    ? Colors.white54
                                    : Colors.amber,
                              ),
                            )
                            // --- 🌟 2. ใส่แอนิเมชันตอนผลลัพธ์โผล่ (Pop Effect) ---
                            .animate(
                              key: ValueKey(result),
                            ) // เปลี่ยน Key เพื่อให้แอนิเมชันเล่นใหม่ตอนผลลัพธ์เปลี่ยน
                            .scale(duration: 400.ms, curve: Curves.easeOutBack)
                            .fadeIn(duration: 300.ms),
                ),
              ),
              const SizedBox(height: 20),
              if (result != null &&
                  !result.contains('ไม่มีร้าน') &&
                  !result.contains('No shops') &&
                  !result.contains('หาพิกัด') &&
                  !result.contains('GPS not found'))
                ElevatedButton.icon(
                      onPressed: () {
                        ref
                            .read(historyProvider.notifier)
                            .addShopToPokedex(result);
                        ref.read(petProvider.notifier).feedPet(40);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(tr(ref, 'check_in_success')),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      icon: const Icon(Icons.check_circle),
                      label: Text(tr(ref, 'check_in_btn')),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    )
                    // --- 🌟 3. ปุ่มเช็กอินเด้งขึ้นมาแบบ Slide Up ---
                    .animate()
                    .slideY(begin: 0.5, duration: 300.ms, curve: Curves.easeOut)
                    .fadeIn(),

              const SizedBox(height: 30),
              SizedBox(
                    height: 80,
                    width: 200,
                    child: ElevatedButton(
                      onPressed: isSpinning ? null : () => spinGacha(ref),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: Colors.grey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                      child: Text(
                        isSpinning
                            ? tr(ref, 'gacha_spinning')
                            : tr(ref, 'gacha_spin_btn'),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                  // --- 🌟 4. ปุ่ม SPIN เต้นตุบๆ (Pulse/Breathing Effect) ถ้าระบบไม่ได้หมุนอยู่ ---
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                    target: isSpinning ? 0 : 1,
                  )
                  .scaleXY(
                    end: 1.05,
                    duration: 600.ms,
                    curve: Curves.easeInOut,
                  ),

              const SizedBox(height: 20),
              Text(
                tr(ref, 'gacha_cost'),
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
