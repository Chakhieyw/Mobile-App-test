import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// ปุ่มวงกลมสำหรับโซเชียล (เช่น Apple / Google)
class SocialButton extends StatelessWidget {
  const SocialButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.size = 60,
  });

  final Widget child;
  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      shape: CircleBorder(side: BorderSide(color: colorScheme.outlineVariant)),
      clipBehavior: Clip.antiAlias,
      color: colorScheme.surface,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          width: size,
          height: size,
          child: Center(child: child),
        ),
      ),
    );
  }
}

/// แถวปุ่มโซเชียล (Apple + Google) ที่ใช้ซ้ำในหน้า Login/Register
class SocialButtonsRow extends StatelessWidget {
  const SocialButtonsRow({
    super.key,
    this.onApplePressed,
    this.onGooglePressed,
  });

  final VoidCallback? onApplePressed;
  final VoidCallback? onGooglePressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SocialButton(
          onPressed: onApplePressed ?? () {},
          child: const Icon(Icons.apple, size: 34),
        ),
        const SizedBox(width: 20),
        SocialButton(
          onPressed: onGooglePressed ?? () {},
          child: const Text(
            'G',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: AppColors.googleBlue,
            ),
          ),
        ),
      ],
    );
  }
}
