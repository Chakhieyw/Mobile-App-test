import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/utils/validators.dart';
import 'package:flutter_application_1/core/widgets/app_card.dart';
import 'package:flutter_application_1/core/widgets/app_page_layout.dart';
import 'package:flutter_application_1/core/widgets/app_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// หน้าเพิ่มลิงก์ภายนอก
class ExternalLinkPage extends StatefulWidget {
  const ExternalLinkPage({super.key});

  @override
  State<ExternalLinkPage> createState() => _ExternalLinkPageState();
}

class _ExternalLinkPageState extends State<ExternalLinkPage> {
  final _formKey = GlobalKey<FormState>();
  final _urlController = TextEditingController();
  final _titleController = TextEditingController();

  @override
  void dispose() {
    _urlController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  void _onSave() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    // ส่งค่ากลับให้หน้าที่เปิดหน้านี้
    Navigator.pop<Map<String, String>>(context, {
      'url': _urlController.text.trim(),
      'title': _titleController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return SubPageLayout(
      title: 'เพิ่มลิงก์ภายนอก',
      onBack: () => Navigator.maybePop(context),
      trailing: IconButton(
        tooltip: 'บันทึก',
        onPressed: _onSave,
        icon: const Icon(Icons.check, size: 24),
        color: AppColors.actionBlue,
      ),
      content: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CardHeading(
                title: 'เพิ่มลิงก์ภายนอก',
                description:
                    'เพิ่มลิงก์ภายนอกของคุณเพื่อเพิ่มช่องทางติดต่อภายนอก',
              ),
              const SizedBox(height: 18),

              AppTextField(
                label: 'URL',
                hintText: 'URL',
                controller: _urlController,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                prefixIcon: const Icon(Icons.link, size: 18),
                validator: Validators.url,
              ),
              const SizedBox(height: 12),

              AppTextField(
                label: 'ชื่อเรื่อง',
                hintText: 'ชื่อเรื่อง',
                controller: _titleController,
                textInputAction: TextInputAction.done,
                prefixIcon: const Icon(Icons.article_outlined, size: 18),
                validator: Validators.title,
                onFieldSubmitted: (_) => _onSave(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
