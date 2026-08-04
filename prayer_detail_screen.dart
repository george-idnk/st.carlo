import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/prayer_text.dart';
import '../../widgets/byzantine_header.dart';

class PrayerDetailScreen extends StatelessWidget {
  final PrayerText prayer;
  const PrayerDetailScreen({super.key, required this.prayer});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      appBar: AppBar(title: Text(prayer.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const ByzantineHeader(),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Text(
                  prayer.body,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body(onSurface).copyWith(height: 2.0, fontSize: 17),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Icon(Icons.church, color: AppColors.royalGold, size: 22),
          ],
        ),
      ),
    );
  }
}
