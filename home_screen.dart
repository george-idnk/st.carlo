import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/event_provider.dart';
import '../../providers/reading_provider.dart';
import '../../widgets/byzantine_header.dart';
import '../../widgets/section_card.dart';
import '../../widgets/app_bottom_nav.dart';
import '../calendar/calendar_screen.dart';
import '../prayer_request/prayer_request_screen.dart';
import '../readings/daily_readings_screen.dart';
import '../prayers/prayers_screen.dart';
import '../gallery/gallery_screen.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  void _onNavTap(int index) {
    setState(() => _navIndex = index);
    final routes = [
      null,
      const CalendarScreen(),
      const DailyReadingsScreen(),
      const PrayersScreen(),
      const SettingsScreen(),
    ];
    final target = routes[index];
    if (target != null) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => target))
          .then((_) => setState(() => _navIndex = 0));
    }
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final reading = context.watch<ReadingProvider>().today;
    final nextEvent = context.watch<EventProvider>().nextEvent;
    final dateFormat = intl.DateFormat('EEEE، d MMMM', 'ar');

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => context.read<ReadingProvider>().loadToday(),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
            children: [
              const ByzantineHeader(),
              const SizedBox(height: 14),
              // ترويسة الرعية
              Column(
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.deepRoyalBlue,
                      border: Border.all(color: AppColors.royalGold, width: 1.6),
                    ),
                    child: const Icon(Icons.church, color: AppColors.royalGoldLight, size: 32),
                  ),
                  const SizedBox(height: 10),
                  Text('رعية الروم الملكيين الكاثوليك', style: AppTextStyles.headline(onSurface)),
                  const SizedBox(height: 4),
                  Text(
                    dateFormat.format(DateTime.now()),
                    style: AppTextStyles.caption(onSurface.withValues(alpha: 0.6)),
                  ),
                ],
              ),
              const SizedBox(height: 22),

              // الإنجيل اليومي + آية قصيرة
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.menu_book, color: AppColors.royalGold, size: 20),
                          const SizedBox(width: 8),
                          Text('الإنجيل اليومي', style: AppTextStyles.title(onSurface)),
                        ],
                      ),
                      const Divider(height: 22),
                      Text(
                        reading?.gospel ?? 'جارٍ تحميل القراءات...',
                        style: AppTextStyles.body(onSurface),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.royalGold.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          reading?.shortVerse ?? '',
                          style: AppTextStyles.verse(onSurface),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // نعمة / حكمة اليوم
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(Icons.auto_awesome, color: AppColors.woodBrown, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('نعمة اليوم', style: AppTextStyles.bodyBold(onSurface)),
                            const SizedBox(height: 3),
                            Text(reading?.graceOfDay ?? '', style: AppTextStyles.body(onSurface)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // أقرب موعد
              if (nextEvent != null)
                Card(
                  color: AppColors.deepRoyalBlue,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(Icons.event, color: AppColors.royalGoldLight),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('أقرب موعد', style: AppTextStyles.caption(AppColors.royalGoldLight)),
                              const SizedBox(height: 3),
                              Text(nextEvent.title, style: AppTextStyles.bodyBold(AppColors.ivory)),
                              Text(
                                intl.DateFormat('EEEE d MMMM • hh:mm a', 'ar').format(nextEvent.dateTime),
                                style: AppTextStyles.caption(AppColors.ivory.withValues(alpha: 0.8)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 22),

              // أزرار سريعة
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.25,
                children: [
                  SectionCard(
                    icon: Icons.favorite_border,
                    label: 'طلب صلاة',
                    accentColor: AppColors.deepRed,
                    onTap: () => Navigator.push(
                        context, MaterialPageRoute(builder: (_) => const PrayerRequestScreen())),
                  ),
                  SectionCard(
                    icon: Icons.menu_book_outlined,
                    label: 'القراءات',
                    onTap: () => Navigator.push(
                        context, MaterialPageRoute(builder: (_) => const DailyReadingsScreen())),
                  ),
                  SectionCard(
                    icon: Icons.photo_library_outlined,
                    label: 'النشاطات',
                    onTap: () =>
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const GalleryScreen())),
                  ),
                  SectionCard(
                    icon: Icons.volunteer_activism_outlined,
                    label: 'الصلوات',
                    onTap: () =>
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const PrayersScreen())),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(currentIndex: _navIndex, onTap: _onNavTap),
    );
  }
}
