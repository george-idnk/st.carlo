import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart' as intl;
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/reading_provider.dart';
import '../../widgets/byzantine_header.dart';

class DailyReadingsScreen extends StatelessWidget {
  const DailyReadingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final provider = context.watch<ReadingProvider>();
    final reading = provider.today;

    return Scaffold(
      appBar: AppBar(
        title: const Text('القراءات اليومية'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(16),
          child: ByzantineHeader(height: 16),
        ),
      ),
      body: provider.isLoading || reading == null
          ? const Center(child: CircularProgressIndicator(color: AppColors.royalGold))
          : RefreshIndicator(
              onRefresh: provider.loadToday,
              child: ListView(
                padding: const EdgeInsets.all(18),
                children: [
                  Center(
                    child: Text(
                      intl.DateFormat('EEEE، d MMMM yyyy', 'ar').format(reading.date),
                      style: AppTextStyles.caption(onSurface.withValues(alpha: 0.6)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _ReadingCard(title: 'الإنجيل', icon: Icons.menu_book, content: reading.gospel),
                  const SizedBox(height: 14),
                  _ReadingCard(title: 'الرسالة', icon: Icons.mail_outline, content: reading.epistle),
                  if (reading.sundayReading != null) ...[
                    const SizedBox(height: 14),
                    _ReadingCard(
                        title: 'قراءات الأحد', icon: Icons.wb_sunny_outlined, content: reading.sundayReading!),
                  ],
                  const SizedBox(height: 14),
                  _ReadingCard(
                      title: 'نعمة اليوم', icon: Icons.auto_awesome, content: reading.graceOfDay, gold: true),
                  const SizedBox(height: 14),
                  _ReadingCard(
                      title: 'حكمة اليوم', icon: Icons.lightbulb_outline, content: reading.wisdomOfDay, gold: true),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      'الطقس البيزنطي - كنيسة الروم الملكيين الكاثوليك',
                      style: AppTextStyles.caption(onSurface.withValues(alpha: 0.45)),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _ReadingCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String content;
  final bool gold;

  const _ReadingCard({required this.title, required this.icon, required this.content, this.gold = false});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final accent = gold ? AppColors.royalGold : AppColors.deepRoyalBlue;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: accent, size: 20),
                const SizedBox(width: 8),
                Text(title, style: AppTextStyles.title(onSurface)),
              ],
            ),
            const Divider(height: 20),
            Text(content, style: AppTextStyles.body(onSurface)),
          ],
        ),
      ),
    );
  }
}
