import 'package:geolocator/geolocator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// FutureProvider จะจัดการสถานะ Loading, Error และ Data ให้เราอัตโนมัติ
final locationProvider = FutureProvider<Position>((ref) async {
  bool serviceEnabled;
  LocationPermission permission;

  // 1. เช็กว่าผู้ใช้เปิด GPS ในเครื่องหรือยัง
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return Future.error('คุณยังไม่ได้เปิด GPS (Location Services)');
  }

  // 2. เช็กว่าแอปได้รับอนุญาตให้ใช้ GPS หรือยัง
  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    // ถ้ายัง ให้เด้ง Pop-up ขออนุญาต
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error('แอปถูกปฏิเสธการเข้าถึงตำแหน่ง');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    return Future.error('แอปถูกบล็อก GPS ถาวร ต้องไปแก้ใน Settings');
  }

  // 3. ถ้าผ่านหมดทุกด่าน ให้ดึงพิกัดปัจจุบันมาเลย!
  return await Geolocator.getCurrentPosition();
});
