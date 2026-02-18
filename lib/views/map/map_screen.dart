import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/location_provider.dart';
import '../../core/localization_provider.dart'; // <--- เรียกใช้ตัวแปลภาษา

class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationAsyncValue = ref.watch(locationProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr(ref, 'map_title')), // <---
        centerTitle: true,
        backgroundColor: Colors.blue.shade100,
      ),
      body: Center(
        child: locationAsyncValue.when(
          // 1. สถานะกำลังโหลด
          loading: () => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                tr(ref, 'map_loading'),
                style: const TextStyle(fontSize: 18),
              ), // <---
            ],
          ),

          // 2. สถานะเกิดข้อผิดพลาด
          error: (error, stack) => Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_off, size: 80, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  error
                      .toString(), // (อันนี้ดึงจาก Error จริง เลยไม่ต้องครอบ tr)
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, color: Colors.red),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => ref.refresh(locationProvider),
                  icon: const Icon(Icons.refresh),
                  label: Text(tr(ref, 'map_retry')), // <---
                ),
              ],
            ),
          ),

          // 3. สถานะสำเร็จ
          data: (position) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.my_location, size: 80, color: Colors.green),
              const SizedBox(height: 16),
              Text(
                tr(ref, 'map_found'), // <---
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text('${tr(ref, 'map_lat')}: ${position.latitude}'), // <---
                    Text(
                      '${tr(ref, 'map_lng')}: ${position.longitude}',
                    ), // <---
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Text(
                tr(ref, 'map_future'), // <---
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
