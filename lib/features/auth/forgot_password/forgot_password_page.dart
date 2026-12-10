import 'package:flutter_application_1/core/widgets/app_page_layout.dart';
import 'package:flutter_application_1/core/widgets/app_primary_button.dart';
import 'package:flutter_application_1/core/widgets/app_text_field.dart';
import 'package:flutter_application_1/core/widgets/auth_intro.dart';
import 'package:material_ui/material_ui.dart';

/// หน้า "ลืมรหัสผ่าน" — ตั้งรหัสผ่านใหม่
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  void _onSubmit() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('ยืนยันรหัสผ่านใหม่ — ยังไม่ได้เชื่อมต่อระบบ'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuthPageLayout(
      children: [
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: PageHeader(
            title: 'ลืมรหัสผ่าน',
            onBack: () => Navigator.maybePop(context),
          ),
        ),
        const SizedBox(height: 28),

        AuthIntro(
          icon: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              Icons.shield_outlined,
              color: colorScheme.onPrimary,
              size: 34,
            ),
          ),
          title: 'ตั้งรหัสผ่านใหม่',
          subtitle:
              'โปรดตั้งรหัสผ่านใหม่เพื่อรักษาความปลอดภัยบัญชี MyPaws ของคุณ',
          spacing: 20,
        ),
        const SizedBox(height: 26),

        AppTextField(
          label: 'รหัสผ่านใหม่',
          hintText: 'กรอกรหัสผ่านใหม่',
          obscureText: _obscureNew,
          textInputAction: TextInputAction.next,
          prefixIcon: const Icon(Icons.lock_outline, size: 18),
          onToggleObscure: () {
            setState(() => _obscureNew = !_obscureNew);
          },
        ),
        const SizedBox(height: 18),

        AppTextField(
          label: 'ยืนยันรหัสผ่านใหม่',
          hintText: 'ยืนยันรหัสผ่านใหม่',
          obscureText: _obscureConfirm,
          textInputAction: TextInputAction.done,
          prefixIcon: const Icon(Icons.lock_outline, size: 18),
          onFieldSubmitted: (_) => _onSubmit(),
          onToggleObscure: () {
            setState(() => _obscureConfirm = !_obscureConfirm);
          },
        ),
        const SizedBox(height: 24),

        AppPrimaryButton(label: 'ยืนยัน', onPressed: _onSubmit),
      ],
    );
  }
}
