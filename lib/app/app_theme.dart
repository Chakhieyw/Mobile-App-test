import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// ธีมของแอป — รวมสีและฟอนต์ไว้ที่เดียว
abstract final class AppTheme {
  /// ฟอนต์หลัก (รองรับภาษาไทย) — เปลี่ยนชื่อฟอนต์ที่นี่ที่เดียว
  static TextTheme textTheme(TextTheme base) => GoogleFonts.kanitTextTheme(base);

  static ThemeData light() {
    final base = ThemeData(
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
      ),
    );

    return base.copyWith(
      textTheme: textTheme(base.textTheme),
      primaryTextTheme: textTheme(base.primaryTextTheme),
    );
  }
}
