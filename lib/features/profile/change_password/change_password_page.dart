import 'package:flutter_application_1/core/utils/validators.dart';
import 'package:flutter_application_1/core/widgets/app_card.dart';
import 'package:flutter_application_1/core/widgets/app_page_layout.dart';
import 'package:flutter_application_1/core/widgets/app_primary_button.dart';
import 'package:flutter_application_1/core/widgets/app_text_field.dart';
import 'package:flutter_application_1/features/auth/data/auth_service.dart';
import 'package:material_ui/material_ui.dart';

/// หน้าเปลี่ยนรหัสผ่าน
class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _isSubmitting = true);
    final result = await AuthService.instance.changePassword(
      currentPassword: _currentController.text,
      newPassword: _newController.text,
    );
    if (!mounted) {
      return;
    }
    setState(() => _isSubmitting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.isSuccess ? 'เปลี่ยนรหัสผ่านเรียบร้อย' : result.message!,
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubPageLayout(
      title: 'เปลี่ยนรหัสผ่าน',
      onBack: () => Navigator.maybePop(context),
      content: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CardHeading(
                title: 'เปลี่ยนรหัสผ่าน',
                description:
                    'รหัสผ่านของคุณต้องมีความยาวอย่างน้อย 8 ตัวอักษร '
                    'และประกอบด้วยตัวเลข ตัวอักษร และอักขระพิเศษ (!@#%)',
              ),
              const SizedBox(height: 18),

              AppTextField(
                label: 'รหัสผ่านปัจจุบัน',
                hintText: 'รหัสผ่านปัจจุบัน',
                controller: _currentController,
                obscureText: _obscureCurrent,
                textInputAction: TextInputAction.next,
                prefixIcon: const Icon(Icons.lock_outline, size: 18),
                validator: (value) =>
                    Validators.required(value, 'กรุณากรอกรหัสผ่านปัจจุบัน'),
                onToggleObscure: () {
                  setState(() => _obscureCurrent = !_obscureCurrent);
                },
              ),
              const SizedBox(height: 12),

              AppTextField(
                label: 'รหัสผ่านใหม่',
                hintText: 'รหัสผ่านใหม่',
                controller: _newController,
                obscureText: _obscureNew,
                textInputAction: TextInputAction.next,
                prefixIcon: const Icon(Icons.lock_outline, size: 18),
                validator: (value) =>
                    Validators.newPassword(value, _currentController.text),
                onToggleObscure: () {
                  setState(() => _obscureNew = !_obscureNew);
                },
              ),
              const SizedBox(height: 12),

              AppTextField(
                label: 'ยืนยันรหัสผ่านใหม่',
                hintText: 'ยืนยันรหัสผ่านใหม่',
                controller: _confirmController,
                obscureText: _obscureConfirm,
                textInputAction: TextInputAction.done,
                prefixIcon: const Icon(Icons.lock_outline, size: 18),
                validator: (value) =>
                    Validators.confirmPassword(value, _newController.text),
                onFieldSubmitted: (_) => _onSubmit(),
                onToggleObscure: () {
                  setState(() => _obscureConfirm = !_obscureConfirm);
                },
              ),
            ],
          ),
        ),
      ),
      bottom: AppPrimaryButton(
        label: 'เปลี่ยนรหัสผ่าน',
        height: 48,
        isLoading: _isSubmitting,
        onPressed: _onSubmit,
      ),
    );
  }
}
