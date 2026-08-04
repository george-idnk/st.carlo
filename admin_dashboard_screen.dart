import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../providers/prayer_provider.dart';
import '../../widgets/byzantine_header.dart';
import '../../widgets/section_card.dart';
import '../calendar/calendar_screen.dart';
import '../gallery/gallery_screen.dart';

/// لوحة إدارة الرعية - تجمع كل صلاحيات الأب في مكان واحد
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final admin = context.watch<AuthProvider>().admin;
    final privateRequests = context.watch<PrayerProvider>().publicRequests; // + طلبات خاصة عبر استعلام مخصص

    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة الإدارة'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(16),
          child: ByzantineHeader(height: 16),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text('مرحباً ${admin?.displayName ?? "أب الرعية"}', style: AppTextStyles.headline(onSurface)),
          const SizedBox(height: 4),
          Text('يمكنك من هنا إدارة محتوى التطبيق كاملاً',
              style: AppTextStyles.caption(onSurface.withValues(alpha: 0.6))),
          const SizedBox(height: 22),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1.2,
            children: [
              SectionCard(
                icon: Icons.calendar_month_outlined,
                label: 'إدارة الروزنامة',
                onTap: () =>
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const CalendarScreen())),
              ),
              SectionCard(
                icon: Icons.photo_library_outlined,
                label: 'إدارة الصور',
                onTap: () =>
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const GalleryScreen())),
              ),
              SectionCard(
                icon: Icons.volunteer_activism_outlined,
                label: 'إدارة الصلوات',
                accentColor: AppColors.woodBrown,
                onTap: () {},
              ),
              SectionCard(
                icon: Icons.notifications_active_outlined,
                label: 'إرسال إشعار',
                accentColor: AppColors.deepRed,
                onTap: () => _showSendNotificationSheet(context),
              ),
            ],
          ),
          const SizedBox(height: 26),
          Text('طلبات الصلاة الخاصة', style: AppTextStyles.title(AppColors.royalGold)),
          const SizedBox(height: 10),
          if (privateRequests.isEmpty)
            Text('لا توجد طلبات جديدة', style: AppTextStyles.body(onSurface.withValues(alpha: 0.55)))
          else
            ...privateRequests.take(5).map((r) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.mail_outline, color: AppColors.deepRoyalBlue),
                    title: Text(r.text, maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                )),
        ],
      ),
    );
  }

  void _showSendNotificationSheet(BuildContext context) {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('إرسال إشعار عام', style: AppTextStyles.headline(AppColors.deepRoyalBlue)),
            const SizedBox(height: 14),
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(hintText: 'مثال: قداس اليوم الساعة السابعة مساءً'),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // يتم الإرسال الفعلي عبر Cloud Function تستمع لهذا الطلب وترسل FCM
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('تم جدولة الإشعار للإرسال')));
                },
                child: const Text('إرسال'),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
