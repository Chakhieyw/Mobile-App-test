import 'package:flutter_application_1/core/utils/validators.dart';
import 'package:flutter_application_1/core/widgets/app_card.dart';
import 'package:flutter_application_1/core/widgets/app_page_layout.dart';
import 'package:flutter_application_1/core/widgets/app_primary_button.dart';
import 'package:flutter_application_1/core/widgets/app_text_field.dart';
import 'package:flutter_application_1/features/auth/data/auth_service.dart';
import 'package:material_ui/material_ui.dart';

/// หน้าเปลี่ยนที่อยู่อีเมล
class ChangeEmailPage extends StatefulWidget {
  const ChangeEmailPage({super.key, this.currentEmail = 'user@example.com'});

  /// อีเมลปัจจุบัน (ในอนาคตส่งมาจาก state ผู้ใช้)
  final String currentEmail;

  @override
  State<ChangeEmailPage> createState() => _ChangeEmailPageState();
}

class _ChangeEmailPageState extends State<ChangeEmailPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _isSubmitting = true);
    final result = await AuthService.instance.changeEmail(
      newEmail: _emailController.text.trim(),
    );
    if (!mounted) {
      return;
    }
    setState(() => _isSubmitting = false);

    if (!result.isSuccess) {
      _showMessage(result.message!);
      return;
    }

    final newEmail = result.user?.email ?? _emailController.text.trim();
    _showMessage('เปลี่ยนอีเมลเป็น $newEmail เรียบร้อย');
    Navigator.pop(context, newEmail);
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
    return SubPageLayout(
      title: 'เปลี่ยนที่อยู่อีเมล',
      onBack: () => Navigator.maybePop(context),
      content: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CardHeading(
                title: 'เปลี่ยนที่อยู่อีเมล',
                description:
                    'Lorem ipsum dolor sit amet consectetur. '
                    'Id sed urna cras cras vulputate.\n'
                    'อีเมลปัจจุบัน: ${widget.currentEmail}',
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'ที่อยู่อีเมลใหม่:',
                hintText: 'กรอกอีเมลใหม่',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                prefixIcon: const Icon(Icons.mail_outline, size: 18),
                validator: (value) {
                  final invalidEmail = Validators.email(value);
                  if (invalidEmail != null) {
                    return invalidEmail;
                  }
                  if (value?.trim().toLowerCase() ==
                      widget.currentEmail.toLowerCase()) {
                    return 'อีเมลใหม่ต้องไม่ซ้ำกับอีเมลปัจจุบัน';
                  }
                  return null;
                },
                onFieldSubmitted: (_) => _onSubmit(),
              ),
            ],
          ),
        ),
      ),
      bottom: AppPrimaryButton(
        label: 'เปลี่ยนที่อยู่อีเมล',
        height: 48,
        isLoading: _isSubmitting,
        onPressed: _onSubmit,
      ),
    );
  }
}
