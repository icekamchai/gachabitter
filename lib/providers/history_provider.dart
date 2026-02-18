import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/visited_shop.dart';

class HistoryNotifier extends StateNotifier<List<VisitedShop>> {
  HistoryNotifier() : super([]) {
    _loadHistory();
  }

  static const _prefsKey = 'gacha_pokedex';

  // โหลดประวัติเก่าขึ้นมาตอนเปิดแอป
  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final dataString = prefs.getString(_prefsKey);
    if (dataString != null) {
      final List<dynamic> decoded = jsonDecode(dataString);
      state = decoded.map((item) => VisitedShop.fromJson(item)).toList();
    }
  }

  // ฟังก์ชันเพิ่มร้านใหม่เข้าสมุดสะสม
  Future<void> addShopToPokedex(String shopName) async {
    // เอาเฉพาะชื่อร้าน (ตัดข้อความวงเล็บระยะทางออก)
    final cleanName = shopName.split('\n')[0];

    final newShop = VisitedShop(
      name: cleanName,
      // ดึงวันที่ปัจจุบันมาจัดฟอร์แมตง่ายๆ
      date: DateTime.now().toIso8601String().split('T')[0],
    );

    // เอาของใหม่ไปต่อไว้ "หน้าสุด" ของ List เพื่อให้โชว์บนสุด
    state = [newShop, ...state];

    // เซฟลงเครื่อง
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(state.map((e) => e.toJson()).toList());
    await prefs.setString(_prefsKey, encoded);
  }
}

final historyProvider =
    StateNotifierProvider<HistoryNotifier, List<VisitedShop>>((ref) {
      return HistoryNotifier();
    });
