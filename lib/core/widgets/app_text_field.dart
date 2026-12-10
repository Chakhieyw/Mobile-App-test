import 'package:flutter_application_1/core/widgets/app_field_label.dart';
import 'package:material_ui/material_ui.dart';

/// ช่องกรอกพร้อม label ด้านบน และรูปแบบขอบ/ระยะห่างมาตรฐานของแอป
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.onToggleObscure,
    this.prefixIcon,
    this.onFieldSubmitted,
    this.enabled = true,
  });

  final String label;
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  /// true = ซ่อนข้อความ (ใช้กับรหัสผ่าน)
  final bool obscureText;

  /// ถ้าไม่ null จะแสดงปุ่มตาสำหรับซ่อน/แสดง
  final VoidCallback? onToggleObscure;
  final Widget? prefixIcon;
  final ValueChanged<String>? onFieldSubmitted;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(label),
        const SizedBox(height: 7),
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          obscureText: obscureText,
          enabled: enabled,
          onFieldSubmitted: onFieldSubmitted,
          decoration: _decoration(context),
        ),
      ],
    );
  }

  InputDecoration _decoration(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: color, width: width),
    );

    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        fontSize: 14,
        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
      errorStyle: const TextStyle(fontSize: 11.5, height: 1.3),
      isDense: true,
      filled: true,
      fillColor: colorScheme.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      prefixIcon: prefixIcon,
      prefixIconConstraints: const BoxConstraints(minWidth: 42, minHeight: 42),
      suffixIcon: onToggleObscure == null
          ? null
          : IconButton(
              tooltip: obscureText ? 'แสดงรหัสผ่าน' : 'ซ่อนรหัสผ่าน',
              onPressed: onToggleObscure,
              icon: Icon(
                obscureText
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 20,
              ),
            ),
      suffixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      enabledBorder: border(colorScheme.outlineVariant, 1),
      focusedBorder: border(colorScheme.primary, 1.4),
      errorBorder: border(colorScheme.error, 1.2),
      focusedErrorBorder: border(colorScheme.error, 1.6),
      disabledBorder: border(colorScheme.outlineVariant, 1),
    );
  }
}
