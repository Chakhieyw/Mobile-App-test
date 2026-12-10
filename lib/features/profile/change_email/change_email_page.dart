import 'package:flutter_application_1/core/widgets/app_card.dart';
import 'package:flutter_application_1/core/widgets/app_page_layout.dart';
import 'package:flutter_application_1/core/widgets/app_primary_button.dart';
import 'package:flutter_application_1/core/widgets/app_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// หน้าเปลี่ยนที่อยู่อีเมล
class ChangeEmailPage extends StatefulWidget {
  const ChangeEmailPage({super.key});

  @override
  State<ChangeEmailPage> createState() => _ChangeEmailPageState();
}

class _ChangeEmailPageState extends State<ChangeEmailPage> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('เปลี่ยนที่อยู่อีเมล — ยังไม่ได้เชื่อมต่อระบบ'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubPageLayout(
      title: 'เปลี่ยนที่อยู่อีเมล',
      onBack: () => Navigator.maybePop(context),
      content: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CardHeading(
              title: 'เปลี่ยนที่อยู่อีเมล',
              description:
                  'Lorem ipsum dolor sit amet consectetur. '
                  'Id sed urna cras cras vulputate.',
            ),
            const SizedBox(height: 16),
            AppTextField(
              label: 'ที่อยู่อีเมลใหม่:',
              hintText: 'กรอกอีเมลใหม่',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              prefixIcon: const Icon(Icons.mail_outline, size: 18),
              onFieldSubmitted: (_) => _onSubmit(),
            ),
          ],
        ),
      ),
      bottom: AppPrimaryButton(
        label: 'เปลี่ยนที่อยู่อีเมล',
        height: 48,
        onPressed: _onSubmit,
      ),
    );
  }
}
