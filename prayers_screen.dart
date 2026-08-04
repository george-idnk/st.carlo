import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/prayer_text.dart';
import '../../providers/prayer_provider.dart';
import '../../widgets/byzantine_header.dart';
import 'prayer_detail_screen.dart';

class PrayersScreen extends StatelessWidget {
  const PrayersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final prayers = context.watch<PrayerProvider>().prayerTexts;

    // قائمة نائبة تظهر إن لم تتم إضافة صلوات بعد إلى Firestore
    final fallback = <PrayerText>[
      PrayerText(id: '1', title: 'الأبانا', body: 'أبانا الذي في السموات...', category: 'يومية'),
      PrayerText(id: '2', title: 'السلام عليك يا مريم', body: 'السلام عليك يا مريم...', category: 'يومية'),
      PrayerText(id: '3', title: 'قانون الإيمان', body: 'نؤمن بإله واحد...', category: 'يومية'),
      PrayerText(id: '4', title: 'المسبحة الوردية', body: 'أسرار الفرح، الأنوار، الحزن، المجد.', category: 'يومية'),
      PrayerText(id: '5', title: 'صلاة الصباح', body: 'أشكرك يا رب على هذا اليوم الجديد...', category: 'يومية'),
      PrayerText(id: '6', title: 'صلاة المساء', body: 'أشكرك يا رب على نعمك في هذا اليوم...', category: 'يومية'),
      PrayerText(id: '7', title: 'صلاة قبل التناول', body: 'يا رب لست مستحقاً أن تدخل تحت سقفي...', category: 'التناول'),
      PrayerText(id: '8', title: 'صلاة بعد التناول', body: 'أشكرك يا رب لأنك أشبعتني...', category: 'التناول'),
    ];

    final list = prayers.isNotEmpty ? prayers : fallback;
    final categories = list.map((p) => p.category).toSet().toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('الصلوات'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(16),
          child: ByzantineHeader(height: 16),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: categories.map((category) {
          final items = list.where((p) => p.category == category).toList();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                child: Text(category, style: AppTextStyles.title(AppColors.royalGold)),
              ),
              ...items.map((p) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const Icon(Icons.menu_book_outlined, color: AppColors.deepRoyalBlue),
                      title: Text(p.title, style: AppTextStyles.bodyBold(onSurface)),
                      trailing: const Icon(Icons.chevron_left),
                      onTap: () => Navigator.push(
                          context, MaterialPageRoute(builder: (_) => PrayerDetailScreen(prayer: p))),
                    ),
                  )),
            ],
          );
        }).toList(),
      ),
    );
  }
}
