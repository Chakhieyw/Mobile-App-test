import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// หน้าเพิ่มลิงก์ภายนอก — UI + validation เบื้องต้น (ยังไม่ผูก API)
class Externallink extends StatefulWidget {
  const Externallink({super.key});

  @override
  State<Externallink> createState() => _ExternallinkState();
}

class _ExternallinkState extends State<Externallink> {
  /// สีของปุ่มยืนยัน (เครื่องหมายถูก) ตามภาพต้นแบบ
  static const Color _actionBlue = Color(0xFF2D7FF9);

  final _formKey = GlobalKey<FormState>();
  final _urlController = TextEditingController();
  final _titleController = TextEditingController();

  @override
  void dispose() {
    _urlController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  String? _validateUrl(String? value) {
    final url = value?.trim() ?? '';
    if (url.isEmpty) {
      return 'กรุณากรอก URL';
    }
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      return 'รูปแบบ URL ไม่ถูกต้อง (เช่น https://example.com)';
    }
    if (uri.scheme != 'http' && uri.scheme != 'https') {
      return 'URL ต้องขึ้นต้นด้วย http:// หรือ https://';
    }
    return null;
  }

  String? _validateTitle(String? value) {
    final title = value?.trim() ?? '';
    if (title.isEmpty) {
      return 'กรุณากรอกชื่อเรื่อง';
    }
    if (title.length > 60) {
      return 'ชื่อเรื่องยาวเกินไป (ไม่เกิน 60 ตัวอักษร)';
    }
    return null;
  }

  void _onSave() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    // ส่งค่ากลับให้หน้าที่เปิดหน้านี้ (เช่น หน้าโปรไฟล์) ไปแสดงในรายการ
    Get.back<Map<String, String>>(
      result: {
        'url': _urlController.text.trim(),
        'title': _titleController.text.trim(),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLow,
      body: SafeArea(
        child: Column(
          children: [
            // แถบหัวเรื่อง: ย้อนกลับ + หัวข้อ + ยืนยัน
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 8, 4),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Material(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => Get.back(),
                        child: const SizedBox(
                          width: 40,
                          height: 40,
                          child: Icon(Icons.arrow_back, size: 20),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    'เพิ่มลิงก์ภายนอก',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      tooltip: 'บันทึก',
                      onPressed: _onSave,
                      icon: const Icon(Icons.check, size: 24),
                      color: _actionBlue,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // เนื้อหา
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'เพิ่มลิงก์ภายนอก',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'เพิ่มลิงก์ภายนอกของคุณเพื่อเพิ่มช่องทางติดต่อภายนอก',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 18),

                        // URL
                        const _FieldLabel('URL'),
                        const SizedBox(height: 7),
                        TextFormField(
                          controller: _urlController,
                          keyboardType: TextInputType.url,
                          textInputAction: TextInputAction.next,
                          validator: _validateUrl,
                          decoration: _inputDecoration(
                            context,
                            hintText: 'URL',
                            prefixIcon: const Icon(Icons.link, size: 18),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // ชื่อเรื่อง
                        const _FieldLabel('ชื่อเรื่อง'),
                        const SizedBox(height: 7),
                        TextFormField(
                          controller: _titleController,
                          textInputAction: TextInputAction.done,
                          validator: _validateTitle,
                          onFieldSubmitted: (_) => _onSave(),
                          decoration: _inputDecoration(
                            context,
                            hintText: 'ชื่อเรื่อง',
                            prefixIcon: const Icon(
                              Icons.article_outlined,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context, {
    required String hintText,
    required Widget prefixIcon,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(9),
      borderSide: BorderSide(color: color, width: width),
    );

    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        fontSize: 13,
        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
      errorStyle: const TextStyle(fontSize: 11.5, height: 1.3),
      isDense: true,
      filled: true,
      fillColor: colorScheme.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      prefixIcon: prefixIcon,
      prefixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 40),
      enabledBorder: border(colorScheme.outlineVariant, 1),
      focusedBorder: border(colorScheme.primary, 1.4),
      errorBorder: border(colorScheme.error, 1.2),
      focusedErrorBorder: border(colorScheme.error, 1.6),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
