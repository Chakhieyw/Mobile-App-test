import 'package:material_ui/material_ui.dart';

/// ปุ่มย้อนกลับแบบวงกลมมนที่ใช้ในหน้าต่าง ๆ
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onTap, this.tooltip = 'ย้อนกลับ'});

  /// ค่าเริ่มต้นคือย้อนกลับหน้าจอก่อนหน้า
  final VoidCallback? onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap ?? () => Navigator.maybePop(context),
        child: Tooltip(
          message: tooltip,
          child: const SizedBox(
            width: 40,
            height: 40,
            child: Icon(Icons.arrow_back, size: 20),
          ),
        ),
      ),
    );
  }
}
