import 'package:flutter_application_1/app/app_routes.dart';
import 'package:flutter_application_1/core/utils/validators.dart';
import 'package:flutter_application_1/core/widgets/app_divider_text.dart';
import 'package:flutter_application_1/core/widgets/app_logo.dart';
import 'package:flutter_application_1/core/widgets/app_page_layout.dart';
import 'package:flutter_application_1/core/widgets/app_primary_button.dart';
import 'package:flutter_application_1/core/widgets/app_text_field.dart';
import 'package:flutter_application_1/core/widgets/auth_intro.dart';
import 'package:flutter_application_1/core/widgets/social_button.dart';
import 'package:flutter_application_1/features/auth/data/auth_service.dart';
import 'package:material_ui/material_ui.dart';

/// หน้าเข้าสู่ระบบ
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _rememberMe = false;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _isSubmitting = true);
    final result = await AuthService.instance.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
    if (!mounted) {
      return;
    }
    setState(() => _isSubmitting = false);

    _showMessage(
      result.isSuccess
          ? 'เข้าสู่ระบบสำเร็จ (${result.user!.email})'
          : result.message!,
    );
  }

  Future<void> _onSocialSignIn(Future<AuthResult> Function() action) async {
    setState(() => _isSubmitting = true);
    final result = await action();
    if (!mounted) {
      return;
    }
    setState(() => _isSubmitting = false);
    _showMessage(result.isSuccess ? 'เข้าสู่ระบบสำเร็จ' : result.message!);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AuthPageLayout(
      formKey: _formKey,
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
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          validator: Validators.email,
        ),
        const SizedBox(height: 16),

        AppTextField(
          label: 'รหัสผ่าน',
          hintText: 'Abc1234',
          controller: _passwordController,
          obscureText: _obscurePassword,
          textInputAction: TextInputAction.done,
          validator: (value) => Validators.required(value, 'กรุณากรอกรหัสผ่าน'),
          onFieldSubmitted: (_) => _onSubmit(),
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

        AppPrimaryButton(
          label: 'เข้าสู่ระบบ',
          isLoading: _isSubmitting,
          onPressed: _onSubmit,
        ),
        const SizedBox(height: 24),

        const AppDividerText('หรือเข้าสู่ระบบกับ'),
        const SizedBox(height: 18),

        SocialButtonsRow(
          onApplePressed: () =>
              _onSocialSignIn(AuthService.instance.signInWithApple),
          onGooglePressed: () =>
              _onSocialSignIn(AuthService.instance.signInWithGoogle),
        ),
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
