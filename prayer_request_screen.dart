import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart' as intl;
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/prayer_request.dart';
import '../../providers/prayer_provider.dart';
import '../../widgets/byzantine_header.dart';

class PrayerRequestScreen extends StatefulWidget {
  const PrayerRequestScreen({super.key});

  @override
  State<PrayerRequestScreen> createState() => _PrayerRequestScreenState();
}

class _PrayerRequestScreenState extends State<PrayerRequestScreen> with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  bool _isPublic = true;
  bool _submitting = false;
  late final TabController _tabController;

  // في تطبيق حقيقي: استخدم معرّف جهاز أو Firebase Anonymous Auth
  final String _deviceUid = 'local_device';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  Future<void> _submit() async {
    if (_controller.text.trim().isEmpty) return;
    setState(() => _submitting = true);
    await context.read<PrayerProvider>().submitRequest(PrayerRequest(
          id: '',
          text: _controller.text.trim(),
          isPublic: _isPublic,
          createdAt: DateTime.now(),
          submitterUid: _deviceUid,
        ));
    setState(() => _submitting = false);
    _controller.clear();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم إرسال طلب الصلاة 🙏')),
      );
      _tabController.animateTo(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        title: const Text('طلب صلاة'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [Tab(text: 'طلب جديد'), Tab(text: 'طلبات المؤمنين')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ------- تبويب: طلب جديد -------
          SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ByzantineHeader(),
                const SizedBox(height: 14),
                Text('شاركنا طلب صلاتك', style: AppTextStyles.headline(onSurface)),
                const SizedBox(height: 6),
                Text('"اطلبوا تُعطوا" (متى ٧: ٧)', style: AppTextStyles.caption(onSurface.withValues(alpha: 0.6))),
                const SizedBox(height: 18),
                TextField(
                  controller: _controller,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'مثال: أطلب الصلاة من أجل مريض...',
                  ),
                ),
                const SizedBox(height: 18),
                Card(
                  child: Column(
                    children: [
                      RadioListTile<bool>(
                        value: false,
                        groupValue: _isPublic,
                        onChanged: (v) => setState(() => _isPublic = v!),
                        title: const Text('إرسال إلى أب الرعية فقط'),
                        secondary: const Icon(Icons.lock_outline, color: AppColors.woodBrown),
                      ),
                      RadioListTile<bool>(
                        value: true,
                        groupValue: _isPublic,
                        onChanged: (v) => setState(() => _isPublic = v!),
                        title: const Text('نشر الطلب ليصلي المؤمنون من أجله'),
                        secondary: const Icon(Icons.groups_outlined, color: AppColors.royalGold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitting ? null : _submit,
                    icon: const Icon(Icons.send),
                    label: Text(_submitting ? 'جارٍ الإرسال...' : 'إرسال الطلب'),
                  ),
                ),
              ],
            ),
          ),

          // ------- تبويب: الطلبات العامة -------
          Consumer<PrayerProvider>(
            builder: (context, provider, _) {
              if (provider.publicRequests.isEmpty) {
                return Center(
                  child: Text('لا توجد طلبات صلاة معلنة حالياً',
                      style: AppTextStyles.body(onSurface.withValues(alpha: 0.6))),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: provider.publicRequests.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final req = provider.publicRequests[i];
                  final prayed = provider.hasPrayedFor(req.id);
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(req.text, style: AppTextStyles.body(onSurface)),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                intl.DateFormat('d MMM، hh:mm a', 'ar').format(req.createdAt),
                                style: AppTextStyles.caption(onSurface.withValues(alpha: 0.55)),
                              ),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: prayed ? null : () => provider.markPrayed(req.id),
                                icon: Icon(
                                  prayed ? Icons.favorite : Icons.favorite_border,
                                  size: 18,
                                  color: AppColors.deepRed,
                                ),
                                label: Text(prayed ? 'صليتَ لأجل هذا' : 'صليت لأجل هذا الطلب'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
