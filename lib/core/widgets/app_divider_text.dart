import 'package:material_ui/material_ui.dart';

/// เส้นคั่นพร้อมข้อความกลาง (เช่น "หรือเข้าสู่ระบบกับ")
class AppDividerText extends StatelessWidget {
  const AppDividerText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        const Expanded(child: Divider(height: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const Expanded(child: Divider(height: 1)),
      ],
    );
  }
}
