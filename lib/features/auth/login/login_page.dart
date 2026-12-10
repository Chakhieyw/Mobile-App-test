import 'package:flutter_application_1/app/app_routes.dart';
import 'package:flutter_application_1/core/widgets/app_divider_text.dart';
import 'package:flutter_application_1/core/widgets/app_logo.dart';
import 'package:flutter_application_1/core/widgets/app_page_layout.dart';
import 'package:flutter_application_1/core/widgets/app_primary_button.dart';
import 'package:flutter_application_1/core/widgets/app_text_field.dart';
import 'package:flutter_application_1/core/widgets/auth_intro.dart';
import 'package:flutter_application_1/core/widgets/social_button.dart';
import 'package:material_ui/material_ui.dart';

/// หน้าเข้าสู่ระบบ
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscurePassword = true;
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AuthPageLayout(
      children: [
        const SizedBox(height: 90),
        const AuthIntro(
          icon: AppLogo(),
          title: 'เข้าสู่ระบบ',
          subtitle: 'ยินดีต้อนรับกลับ! เข้าสู่ระบบเพื่อใช้งานต่อ',
        ),
        const SizedBox(height: 26),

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

        // จดจำฉัน + ลืมรหัสผ่าน
        Row(
          children: [
            SizedBox(
              width: 28,
              height: 28,
              child: Checkbox(
                value: _rememberMe,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                onChanged: (value) {
                  setState(() => _rememberMe = value ?? false);
                },
              ),
            ),
            const SizedBox(width: 4),
            Text(
              'จดจำฉัน',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.forgotPassword);
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(0, 32),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'ลืมรหัสผ่าน?',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        AppPrimaryButton(label: 'เข้าสู่ระบบ', onPressed: () {}),
        const SizedBox(height: 24),

        const AppDividerText('หรือเข้าสู่ระบบกับ'),
        const SizedBox(height: 18),

        const SocialButtonsRow(),
        const SizedBox(height: 24),

        AuthLinkRow(
          text: 'ยังไม่มีบัญชี?',
          action: 'สมัครสมาชิก',
          onPressed: () {
            Navigator.pushReplacementNamed(context, AppRoutes.register);
          },
        ),
      ],
    );
  }
}
