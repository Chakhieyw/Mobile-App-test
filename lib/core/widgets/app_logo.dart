import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// โลโก้แบรนด์ (สี่เหลี่ยมมน gradient ส้ม + อุ้งเท้า)
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 58, this.iconSize = 30});

  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.brandOrangeLight, AppColors.brandOrange],
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: AppColors.brandOrange.withValues(alpha: 0.28),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(Icons.pets, color: Colors.white, size: iconSize),
    );
  }
}
