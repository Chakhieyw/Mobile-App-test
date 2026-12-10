import 'package:material_ui/material_ui.dart';

/// สีทั้งหมดของแบรนด์ (ค่าคงที่ที่ใช้ซ้ำทั้งแอป)
abstract final class AppColors {
  /// สีหลักของแบรนด์ (ใช้เป็น `colorScheme.primary`)
  static const Color primary = Color(0xFF462F27);

  /// สีส้มของโลโก้ (gradient)
  static const Color brandOrange = Color(0xFFFF7A1A);
  static const Color brandOrangeLight = Color(0xFFFFA04D);

  /// สีโลโก้ Google (ตัวอักษร G)
  static const Color googleBlue = Color(0xFF4285F4);

  /// สีปุ่มยืนยันในหน้าเพิ่มลิงก์ภายนอก
  static const Color actionBlue = Color(0xFF2D7FF9);
}
