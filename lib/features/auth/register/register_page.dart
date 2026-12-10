import 'package:flutter/gestures.dart';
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

/// หน้าสมัครสมาชิก
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _acceptedTerms = false;
  bool _obscurePassword = true;
  bool _isSubmitting = false;
  late final TapGestureRecognizer _termsTap;

  @override
  void initState() {
    super.initState();
    _termsTap = TapGestureRecognizer()..onTap = _onOpenTerms;
  }

  @override
  void dispose() {
    _termsTap.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onOpenTerms() {
    _showMessage('ข้อกำหนดและเงื่อนไข — ยังไม่ได้เชื่อมต่อหน้าเอกสาร');
  }

  void _toggleTerms() => setState(() => _acceptedTerms = !_acceptedTerms);

  Future<void> _onSubmit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    if (!_acceptedTerms) {
      _showMessage('กรุณายอมรับข้อกำหนดและเงื่อนไขก่อนสมัครสมาชิก');
      return;
    }

    setState(() => _isSubmitting = true);
    final result = await AuthService.instance.register(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
    if (!mounted) {
      return;
    }
    setState(() => _isSubmitting = false);

    _showMessage(
      result.isSuccess
          ? 'สมัครสมาชิกสำเร็จ (${result.user!.email})'
          : result.message!,
    );
    if (result.isSuccess) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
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
          title: 'สมัครสมาชิก',
          subtitle: 'Lorem ipsum dolor sit amet consectetur.',
        ),
        const SizedBox(height: 26),

        AppTextField(
          label: 'ชื่อ',
          hintText: 'examp',
          controller: _nameController,
          textInputAction: TextInputAction.next,
          validator: (value) => Validators.required(value, 'กรุณากรอกชื่อ'),
        ),
        const SizedBox(height: 16),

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
          validator: Validators.password,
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

        AppPrimaryButton(
          label: 'สมัครสมาชิก',
          isLoading: _isSubmitting,
          onPressed: _onSubmit,
        ),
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
