import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/byzantine_header.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      appBar: AppBar(title: const Text('حول التطبيق')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const ByzantineHeader(),
            const SizedBox(height: 20),
            const Icon(Icons.church, color: AppColors.royalGold, size: 56),
            const SizedBox(height: 12),
            Text('رعية الروم الملكيين الكاثوليك', style: AppTextStyles.headline(onSurface)),
            const SizedBox(height: 6),
            Text('الإصدار 1.0.0', style: AppTextStyles.caption(onSurface.withValues(alpha: 0.6))),
            const SizedBox(height: 22),
            Text(
              'هذا التطبيق مصمم لتشجيع المؤمنين على المشاركة في حياة الكنيسة، '
              'ومتابعة روزنامة القداديس والنشاطات، والصلاة معاً، وقراءة كلمة الله يومياً — '
              'بروح بيزنطية أصيلة وبساطة عصرية.',
              textAlign: TextAlign.center,
              style: AppTextStyles.body(onSurface),
            ),
            const SizedBox(height: 22),
            const Divider(),
            const SizedBox(height: 10),
            Text('"كنيسة أنطاكية اليونانية الملكية الكاثوليكية"',
                style: AppTextStyles.caption(onSurface.withValues(alpha: 0.6))),
          ],
        ),
      ),
    );
  }
}
