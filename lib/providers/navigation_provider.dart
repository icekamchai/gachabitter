import 'package:flutter_riverpod/legacy.dart';

// ตัวแปรเก็บค่าตัวเลข Index ปัจจุบันของ Bottom Navigation (เริ่มต้นที่ 0 คือหน้า Home)
final bottomNavIndexProvider = StateProvider<int>((ref) => 0);