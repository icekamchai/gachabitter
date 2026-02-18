import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 1. โมเดลข้อมูลสัตว์เลี้ยง
class PetStats {
  final int level;
  final int currentExp;
  final int maxExp;
  final double hungerLevel; // 0.0 (หิวโซ) ถึง 1.0 (อิ่มแปล้)

  PetStats({
    this.level = 1,
    this.currentExp = 0,
    this.maxExp = 100, // เลเวล 1 ใช้แค่ 100 EXP
    this.hungerLevel = 0.5, // เริ่มต้นมาให้หิวกลางๆ
  });

  PetStats copyWith({
    int? level,
    int? currentExp,
    int? maxExp,
    double? hungerLevel,
  }) {
    return PetStats(
      level: level ?? this.level,
      currentExp: currentExp ?? this.currentExp,
      maxExp: maxExp ?? this.maxExp,
      hungerLevel: hungerLevel ?? this.hungerLevel,
    );
  }

  Map<String, dynamic> toJson() => {
    'level': level,
    'currentExp': currentExp,
    'maxExp': maxExp,
    'hungerLevel': hungerLevel,
  };

  factory PetStats.fromJson(Map<String, dynamic> json) => PetStats(
    level: json['level'] ?? 1,
    currentExp: json['currentExp'] ?? 0,
    maxExp: json['maxExp'] ?? 100,
    hungerLevel: json['hungerLevel'] ?? 0.5,
  );
}

// 2. ลอจิกจัดการ State (เพิ่ม EXP, อัปเลเวล)
class PetNotifier extends StateNotifier<PetStats> {
  PetNotifier() : super(PetStats()) {
    _loadPet(); // โหลดข้อมูลตอนเปิดแอป
  }

  static const _key = 'gacha_pet_stats_v1';

  Future<void> _loadPet() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);
    if (data != null) {
      state = PetStats.fromJson(jsonDecode(data));
    }
  }

  Future<void> _savePet() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(state.toJson()));
  }

  // ฟังก์ชันให้อาหาร (เรียกตอนกดเช็กอิน)
  void feedPet(int expAmount) {
    int newExp = state.currentExp + expAmount;
    int newLevel = state.level;
    int newMaxExp = state.maxExp;

    // กินบุฟเฟต์แล้วอิ่มขึ้น 50%
    double newHunger = state.hungerLevel + 0.5;
    if (newHunger > 1.0) newHunger = 1.0; // อิ่มสุดได้แค่ 1.0 (100%)

    // ลอจิก Level Up!
    if (newExp >= newMaxExp) {
      newLevel++;
      newExp -= newMaxExp;
      // หลอด EXP ของเลเวลถัดไปจะยาวขึ้น 1.5 เท่า (ความยากเพิ่มขึ้น)
      newMaxExp = (newMaxExp * 1.5).toInt();
    }

    // อัปเดต State และเซฟลงเครื่อง
    state = state.copyWith(
      level: newLevel,
      currentExp: newExp,
      maxExp: newMaxExp,
      hungerLevel: newHunger,
    );
    _savePet();
  }
}

// 3. Provider สำหรับให้ UI เรียกใช้
final petProvider = StateNotifierProvider<PetNotifier, PetStats>(
  (ref) => PetNotifier(),
);
