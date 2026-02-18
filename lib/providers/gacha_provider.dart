import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:geolocator/geolocator.dart'; // ใช้คำนวณระยะทาง
import 'location_provider.dart'; // ดึงพิกัด GPS ปัจจุบันมาใช้

// 1. สร้างคลาสเก็บข้อมูลร้านอาหารจำลอง
class Restaurant {
  final String name;
  final double lat;
  final double lng;

  Restaurant(this.name, this.lat, this.lng);
}

// ข้อมูลร้านจำลอง (ผมใส่พิกัดคร่าวๆ ในโซนกรุงเทพฯ ไว้ครับ)
final mockRestaurants = [
  Restaurant('สุกี้ตี๋น้อย (สาขาใกล้บ้าน)', 13.7563, 100.5018),
  Restaurant('หมูกระทะคุณเปิ้ล', 13.7650, 100.5380),
  Restaurant('Shabu Shi (ชาบูชิ)', 13.7468, 100.5390),
  Restaurant('บาร์บีคิวพลาซ่า', 13.8282, 100.5615),
  Restaurant('ร้านยำแซ่บสะดุ้ง', 13.7200, 100.5200),
];

// 2. State เดิมของเรา
final isSpinningProvider = StateProvider<bool>((ref) => false);
final gachaResultProvider = StateProvider<String?>((ref) => null);

// 3. ฟังก์ชันสุ่มร้านอาหาร (เวอร์ชันเชื่อม GPS)
Future<void> spinGacha(WidgetRef ref) async {
  ref.read(isSpinningProvider.notifier).state = true;
  ref.read(gachaResultProvider.notifier).state = null;

  // หน่วงเวลาให้ลุ้น 1.5 วินาที
  await Future.delayed(const Duration(milliseconds: 1500));

  try {
    // 📍 ดึงพิกัด GPS ปัจจุบันจาก locationProvider ของเรา
    final currentPosition = await ref.read(locationProvider.future);

    // กำหนดรัศมีการค้นหา (เช่น 10 กิโลเมตร = 10,000 เมตร)
    const double maxRadius = 10000;

    // ตารางเก็บข้อมูลร้านที่เข้ารอบ พร้อมน้ำหนัก (Weight)
    List<Map<String, dynamic>> gachaPool = [];
    double totalWeight = 0;

    // คำนวณระยะทางของทุกร้านเทียบกับจุดที่เราอยู่
    for (var shop in mockRestaurants) {
      double distanceInMeters = Geolocator.distanceBetween(
        currentPosition.latitude,
        currentPosition.longitude,
        shop.lat,
        shop.lng,
      );

      // ถ้าร้านอยู่ในรัศมีที่กำหนด ค่อยเอาใส่ตู้กาชา
      if (distanceInMeters <= maxRadius) {
        // ลอจิก Weight: ยิ่งระยะทางน้อย (ใกล้) น้ำหนักยิ่งเยอะ (โอกาสออกสูง)
        double weight = maxRadius - distanceInMeters;

        gachaPool.add({
          'shop': shop,
          'weight': weight,
          'distance': distanceInMeters,
        });
        totalWeight += weight;
      }
    }

    // ถ้าไม่มีร้านไหนอยู่ในรัศมีเลย
    if (gachaPool.isEmpty) {
      ref.read(gachaResultProvider.notifier).state =
          "ไม่มีร้านในรัศมี 10 กม. เลย\nลองขยับไปที่อื่นดูนะ!";
    } else {
      // 🎲 ระบบสุ่มกาชาแบบ Weighted Random (คล้ายลอจิกเกมสล็อต)
      double randomVal = Random().nextDouble() * totalWeight;
      double currentSum = 0;
      String finalResult = "";

      for (var item in gachaPool) {
        currentSum += item['weight'];
        if (randomVal <= currentSum) {
          // สุ่มโดนร้านนี้! นำชื่อและระยะทางไปแสดงผล
          double distanceKm = item['distance'] / 1000;
          finalResult =
              "${item['shop'].name}\n(ห่างจากคุณ ${distanceKm.toStringAsFixed(1)} กม.)";
          break;
        }
      }

      ref.read(gachaResultProvider.notifier).state = finalResult;
    }
  } catch (error) {
    // กรณีที่ผู้ใช้ยังไม่เปิด GPS หรือไม่อนุญาต
    ref.read(gachaResultProvider.notifier).state =
        "หาพิกัด GPS ไม่เจอ!\nอย่าลืมกดอนุญาตในหน้าแผนที่ก่อนนะ";
  }

  ref.read(isSpinningProvider.notifier).state = false;
}
