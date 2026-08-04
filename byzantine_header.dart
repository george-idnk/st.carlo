import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

/// زخرفة بيزنطية بسيطة تُستخدم أعلى الصفحات فقط (بدون مبالغة)
/// شكل مستوحى من الأقواس والصلبان البيزنطية البسيطة برسم SVG-like عبر CustomPainter
class ByzantineHeader extends StatelessWidget {
  final double height;
  const ByzantineHeader({super.key, this.height = 26});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _ByzantineOrnamentPainter(
          color: isDark ? AppColors.royalGoldLight : AppColors.royalGold,
        ),
      ),
    );
  }
}

class _ByzantineOrnamentPainter extends CustomPainter {
  final Color color;
  _ByzantineOrnamentPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.55)
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()..color = color.withValues(alpha: 0.9);

    final midY = size.height / 2;
    // خط أفقي رفيع
    canvas.drawLine(Offset(0, midY), Offset(size.width, midY), paint);

    // نقطة مركزية على شكل معين صغير (رمز بيزنطي بسيط)
    final center = Offset(size.width / 2, midY);
    final path = Path()
      ..moveTo(center.dx, center.dy - 7)
      ..lineTo(center.dx + 7, center.dy)
      ..lineTo(center.dx, center.dy + 7)
      ..lineTo(center.dx - 7, center.dy)
      ..close();
    canvas.drawPath(path, dotPaint);

    // نقطتان جانبيتان صغيرتان
    canvas.drawCircle(Offset(center.dx - 26, center.dy), 2.4, dotPaint);
    canvas.drawCircle(Offset(center.dx + 26, center.dy), 2.4, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
