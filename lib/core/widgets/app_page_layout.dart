import 'package:flutter_application_1/core/widgets/app_back_button.dart';
import 'package:material_ui/material_ui.dart';

/// โครงหน้ากลางสำหรับฟอร์มที่อยู่บนพื้นหลังปกติ (Login / Register / ลืมรหัสผ่าน)
class AuthPageLayout extends StatelessWidget {
  const AuthPageLayout({super.key, required this.children, this.formKey});

  final List<Widget> children;

  /// ถ้ากำหนด จะห่อเนื้อหาทั้งหมดด้วย `Form` ให้
  final GlobalKey<FormState>? formKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );

    if (formKey != null) {
      content = Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: content,
      );
    }

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

/// แถบหัวเรื่อง: ปุ่มย้อนกลับซ้าย + หัวข้อกลาง + (ถ้ามี) ปุ่มด้านขวา
class PageHeader extends StatelessWidget {
  const PageHeader({
    super.key,
    required this.title,
    this.onBack,
    this.trailing,
  });

  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: AppBackButton(onTap: onBack),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 56),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (trailing != null)
          Align(alignment: Alignment.centerRight, child: trailing),
      ],
    );
  }
}

/// โครงหน้าสำหรับหน้าย่อย: หัวเรื่อง + การ์ดเลื่อนได้ + ปุ่มติดขอบล่าง (ถ้ามี)
class SubPageLayout extends StatelessWidget {
  const SubPageLayout({
    super.key,
    required this.title,
    required this.content,
    this.onBack,
    this.trailing,
    this.bottom,
  });

  final String title;

  /// เนื้อหาหลัก (มักเป็น `AppCard`)
  final Widget content;
  final VoidCallback? onBack;
  final Widget? trailing;

  /// ปุ่มหรือแถบที่ติดขอบล่างจอ
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLow,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 8, 4),
              child: PageHeader(
                title: title,
                onBack: onBack,
                trailing: trailing,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: content,
              ),
            ),
            if (bottom != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: bottom,
              ),
          ],
        ),
      ),
    );
  }
}

/// หัวข้อ + คำอธิบายที่อยู่บนสุดของการ์ด
class CardHeading extends StatelessWidget {
  const CardHeading({super.key, required this.title, this.description});

  final String title;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        if (description != null) ...[
          const SizedBox(height: 6),
          Text(
            description!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }
}
