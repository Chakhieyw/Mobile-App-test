import 'package:flutter/gestures.dart';
import 'package:flutter_application_1/app/app_routes.dart';
import 'package:flutter_application_1/core/widgets/app_divider_text.dart';
import 'package:flutter_application_1/core/widgets/app_logo.dart';
import 'package:flutter_application_1/core/widgets/app_page_layout.dart';
import 'package:flutter_application_1/core/widgets/app_primary_button.dart';
import 'package:flutter_application_1/core/widgets/app_text_field.dart';
import 'package:flutter_application_1/core/widgets/auth_intro.dart';
import 'package:flutter_application_1/core/widgets/social_button.dart';
import 'package:material_ui/material_ui.dart';

/// หน้าสมัครสมาชิก
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool _acceptedTerms = false;
  bool _obscurePassword = true;
  late final TapGestureRecognizer _termsTap;

  @override
  void initState() {
    super.initState();
    _termsTap = TapGestureRecognizer()..onTap = _onOpenTerms;
  }

  @override
  void dispose() {
    _termsTap.dispose();
    super.dispose();
  }

  void _onOpenTerms() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('ข้อกำหนดและเงื่อนไข — ยังไม่ได้เชื่อมต่อหน้าเอกสาร'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _toggleTerms() => setState(() => _acceptedTerms = !_acceptedTerms);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AuthPageLayout(
      children: [
        const SizedBox(height: 90),
        const AuthIntro(
          icon: AppLogo(),
          title: 'สมัครสมาชิก',
          subtitle: 'Lorem ipsum dolor sit amet consectetur.',
        ),
        const SizedBox(height: 26),

        AppTextField(
          label: 'ชื่อ',
          hintText: 'examp',
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),

        AppTextField(
          label: 'อีเมล',
          hintText: 'examp@gmail.com',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),

        AppTextField(
          label: 'รหัสผ่าน',
          hintText: 'Abc1234',
          obscureText: _obscurePassword,
          textInputAction: TextInputAction.done,
          onToggleObscure: () {
            setState(() => _obscurePassword = !_obscurePassword);
          },
        ),
        const SizedBox(height: 12),

        // ยอมรับข้อกำหนดและเงื่อนไข
        InkWell(
          onTap: _toggleTerms,
          borderRadius: BorderRadius.circular(8),
          child: Row(
            children: [
              SizedBox(
                width: 28,
                height: 28,
                child: Checkbox(
                  value: _acceptedTerms,
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  onChanged: (value) {
                    setState(() => _acceptedTerms = value ?? false);
                  },
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                    children: [
                      const TextSpan(text: 'เห็นด้วยกับ '),
                      TextSpan(
                        text: 'ข้อกำหนดและเงื่อนไข',
                        style: TextStyle(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: colorScheme.primary,
                        ),
                        recognizer: _termsTap,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        AppPrimaryButton(label: 'สมัครสมาชิก', onPressed: () {}),
        const SizedBox(height: 24),

        const AppDividerText('หรือสมัครสมาชิกกับ'),
        const SizedBox(height: 18),

        const SocialButtonsRow(),
        const SizedBox(height: 24),

        AuthLinkRow(
          text: 'มีบัญชีอยู่แล้ว?',
          action: 'เข้าสู่ระบบ',
          onPressed: () {
            Navigator.pushReplacementNamed(context, AppRoutes.login);
          },
        ),
      ],
    );
  }
}
