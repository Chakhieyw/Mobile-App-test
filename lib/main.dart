import 'package:flutter_application_1/page/login/login.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  /// ฟอนต์หลักของแอป (รองรับภาษาไทย) — เปลี่ยนชื่อฟอนต์ที่นี่ที่เดียว
  static TextTheme _textTheme(TextTheme base) =>
      GoogleFonts.kanitTextTheme(base);

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF462F27),
        onPrimary: Colors.white,
      ),
    );

    return MaterialApp(
      // ให้ GetX ใช้ navigator ตัวนี้ → Get.to()/Get.back() ใช้ได้โดยไม่ต้องใช้ GetMaterialApp
      navigatorKey: Get.key,
      debugShowCheckedModeBanner: false,
      theme: baseTheme.copyWith(
        textTheme: _textTheme(baseTheme.textTheme),
        primaryTextTheme: _textTheme(baseTheme.primaryTextTheme),
      ),
      home: const Login(),
    );
  }
}
