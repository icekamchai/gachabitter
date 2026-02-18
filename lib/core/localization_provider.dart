import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final languageProvider = StateProvider<String>(
  (ref) => 'en',
); // เริ่มต้นที่อังกฤษ

const Map<String, Map<String, String>> appTranslations = {
  'en': {
    // เมนูด้านล่าง
    'nav_home': 'Home',
    'nav_gacha': 'Gacha',
    'nav_map': 'Radar',
    'nav_pokedex': 'Pokedex',
    'nav_profile': 'Profile',
    // หน้า Home
    'home_art_space': '(Space for cute 2D Art)',
    'home_hungry_1': 'Starving!',
    'home_hungry_2': 'Getting Hungry',
    'home_hungry_3': 'Full & Happy',
    'home_spin_btn': 'Hungry? Spin Now!',
    // หน้า Gacha
    'gacha_title': 'Food Gacha 🎰',
    'gacha_press_spin': 'Press Spin!',
    'gacha_spinning': 'Spinning...',
    'gacha_spin_btn': 'SPIN!',
    'gacha_cost': '1 Ticket / Spin',
    'gacha_no_shop': 'No shops within 10km.\nTry moving somewhere else!',
    'gacha_no_gps':
        'GPS not found!\nPlease allow location access in Radar tab.',
    'check_in_btn': 'Check-in Here!',
    'check_in_success': 'Checked in! Pet gained EXP 🎉',
    // หน้า Radar (Map)
    'map_title': 'Radar 🗺️',
    'map_loading': 'Scanning your location...',
    'map_error': 'Location access denied.',
    'map_retry': 'Try Again',
    'map_found': 'Location Found!',
    'map_lat': 'Latitude (Lat)',
    'map_lng': 'Longitude (Lng)',
    'map_future': '(In the future, we will show\nthis on Google Maps)',
    // หน้า Pokedex
    'pokedex_title': 'Pokedex 📖',
    'pokedex_empty': 'You haven\'t visited any shops yet.\nGo spin the Gacha!',
    'pokedex_date': 'Visited on',
    // หน้า Profile
    'profile_title': 'My Profile 👤', 'profile_guest': 'Guest User',
    'title_1': 'Beginner Foodie 🚶',
    'title_2': 'Bronze Pan 🔥',
    'title_3': 'Gacha God 👑',
    'profile_stats': 'Buffet Stats 📊',
    'profile_stat_shops': 'Shops Visited',
    'profile_stat_level': 'Pet Level',
    'profile_settings': 'Settings ⚙️', 'profile_edit_name': 'Edit Profile Name',
    'profile_sound': 'Sound Effects',
    'profile_about': 'About GachaBite',
    'language_setting': 'Change Language',
  },
  'th': {
    // เมนูด้านล่าง
    'nav_home': 'หน้าหลัก',
    'nav_gacha': 'สุ่มกาชา',
    'nav_map': 'เรดาร์',
    'nav_pokedex': 'สมุดสะสม',
    'nav_profile': 'โปรไฟล์',
    // หน้า Home
    'home_art_space': '(พื้นที่สำหรับ Art 2D สุดน่ารัก)',
    'home_hungry_1': 'หิวโซ!',
    'home_hungry_2': 'เริ่มหิว',
    'home_hungry_3': 'อิ่มแปล้',
    'home_spin_btn': 'หิวแล้ว! สุ่มร้านเลย',
    // หน้า Gacha
    'gacha_title': 'สุ่มร้านอาหาร 🎰',
    'gacha_press_spin': 'กดสปินเลย!',
    'gacha_spinning': 'กำลังสุ่ม...',
    'gacha_spin_btn': 'สุ่มเลย!',
    'gacha_cost': 'ใช้ 1 ตั๋วสุ่ม / ครั้ง',
    'gacha_no_shop': 'ไม่มีร้านในรัศมี 10 กม. เลย\nลองขยับไปที่อื่นดูนะ!',
    'gacha_no_gps': 'หาพิกัด GPS ไม่เจอ!\nอย่าลืมกดอนุญาตในหน้าเรดาร์ก่อนนะ',
    'check_in_btn': 'เช็กอินร้านนี้!',
    'check_in_success': 'เช็กอินสำเร็จ! สัตว์เลี้ยงได้ EXP เพิ่มแล้ว 🎉',
    // หน้า Radar (Map)
    'map_title': 'เรดาร์ค้นหาร้าน (Radar) 🗺️',
    'map_loading': 'กำลังสแกนหาตำแหน่งของคุณ...',
    'map_error': 'ไม่สามารถเข้าถึงตำแหน่งได้',
    'map_retry': 'ลองใหม่อีกครั้ง',
    'map_found': 'พบตำแหน่งของคุณแล้ว!',
    'map_lat': 'ละติจูด (Lat)',
    'map_lng': 'ลองจิจูด (Lng)',
    'map_future': '(ในอนาคตเราจะเอาพิกัดนี้\nไปแสดงบนแผนที่ Google Maps ครับ)',
    // หน้า Pokedex
    'pokedex_title': 'สมุดสะสมร้าน (Pokedex) 📖',
    'pokedex_empty': 'ยังไม่เคยไปกินร้านไหนเลย\nรีบไปสุ่มกาชาเลย!',
    'pokedex_date': 'วันที่ไปเช็กอิน',
    // หน้า Profile
    'profile_title': 'โปรไฟล์ของฉัน 👤', 'profile_guest': 'ผู้ใช้งานทั่วไป',
    'title_1': 'ผู้เริ่มต้นเส้นทางนักชิม 🚶',
    'title_2': 'สายแข็งกระทะทองแดง 🔥',
    'title_3': 'เทพเจ้าแห่งการสุ่ม 👑',
    'profile_stats': 'สถิติการล่าบุฟเฟต์ 📊',
    'profile_stat_shops': 'ร้านที่ไปมาแล้ว',
    'profile_stat_level': 'เลเวลสัตว์เลี้ยง',
    'profile_settings': 'การตั้งค่า ⚙️',
    'profile_edit_name': 'แก้ไขชื่อโปรไฟล์',
    'profile_sound': 'เสียงเอฟเฟกต์ (Sound)',
    'profile_about': 'เกี่ยวกับแอป GachaBite',
    'language_setting': 'เปลี่ยนภาษา',
  },
};

String tr(WidgetRef ref, String key) {
  final lang = ref.watch(languageProvider);
  return appTranslations[lang]?[key] ?? key;
}
