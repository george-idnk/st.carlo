import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../providers/locale_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/byzantine_header.dart';
import '../about/about_screen.dart';
import '../auth/admin_login_screen.dart';
import '../admin/admin_dashboard_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsOn = true;
  bool _massReminders = true;
  bool _youthReminders = true;
  bool _dailyVerse = true;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final themeProvider = context.watch<ThemeProvider>();
    final localeProvider = context.watch<LocaleProvider>();
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(16),
          child: ByzantineHeader(height: 16),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionLabel('الإشعارات'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  value: _notificationsOn,
                  onChanged: (v) => setState(() => _notificationsOn = v),
                  title: const Text('تفعيل الإشعارات'),
                  activeThumbColor: AppColors.royalGold,
                ),
                if (_notificationsOn) ...[
                  const Divider(height: 1),
                  CheckboxListTile(
                    value: _massReminders,
                    onChanged: (v) => setState(() => _massReminders = v!),
                    title: const Text('تذكير بمواعيد القداديس'),
                  ),
                  CheckboxListTile(
                    value: _youthReminders,
                    onChanged: (v) => setState(() => _youthReminders = v!),
                    title: const Text('لقاءات الشبيبة والنشاطات'),
                  ),
                  CheckboxListTile(
                    value: _dailyVerse,
                    onChanged: (v) => setState(() => _dailyVerse = v!),
                    title: const Text('آية اليوم التشجيعية'),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
          _SectionLabel('المظهر'),
          Card(
            child: SwitchListTile(
              value: themeProvider.mode == ThemeMode.dark,
              onChanged: (v) => themeProvider.toggle(v),
              title: const Text('الوضع الداكن'),
              secondary: Icon(
                themeProvider.mode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode,
                color: AppColors.royalGold,
              ),
              activeThumbColor: AppColors.royalGold,
            ),
          ),
          const SizedBox(height: 20),
          _SectionLabel('اللغة'),
          Card(
            child: Column(
              children: [
                RadioListTile<String>(
                  value: 'ar',
                  groupValue: localeProvider.locale.languageCode,
                  onChanged: (v) => localeProvider.setLocale(v!),
                  title: const Text('العربية'),
                ),
                RadioListTile<String>(
                  value: 'en',
                  groupValue: localeProvider.locale.languageCode,
                  onChanged: (v) => localeProvider.setLocale(v!),
                  title: const Text('English (قريباً)'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _SectionLabel('الإدارة'),
          Card(
            child: auth.isAdminLoggedIn
                ? Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.admin_panel_settings, color: AppColors.royalGold),
                        title: const Text('لوحة إدارة الرعية'),
                        trailing: const Icon(Icons.chevron_left),
                        onTap: () => Navigator.push(
                            context, MaterialPageRoute(builder: (_) => const AdminDashboardScreen())),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.logout, color: AppColors.deepRed),
                        title: const Text('تسجيل الخروج'),
                        onTap: () => auth.signOut(),
                      ),
                    ],
                  )
                : ListTile(
                    leading: const Icon(Icons.lock_outline, color: AppColors.woodBrown),
                    title: const Text('تسجيل دخول أب الرعية'),
                    trailing: const Icon(Icons.chevron_left),
                    onTap: () => Navigator.push(
                        context, MaterialPageRoute(builder: (_) => const AdminLoginScreen())),
                  ),
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline, color: AppColors.deepRoyalBlue),
              title: const Text('حول التطبيق'),
              trailing: const Icon(Icons.chevron_left),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen())),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, right: 6),
      child: Text(text, style: AppTextStyles.bodyBold(AppColors.royalGold)),
    );
  }
}
