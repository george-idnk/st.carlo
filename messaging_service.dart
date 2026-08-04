import 'package:firebase_messaging/firebase_messaging.dart';

/// خدمة الإشعارات عبر Firebase Cloud Messaging
/// أنواع الإشعارات: موعد قداس، لقاء شبيبة، عيد، نشاط، قراءة اليوم،
/// الإنجيل اليومي، آية تشجيعية.
class MessagingService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> initialize() async {
    await _messaging.requestPermission(alert: true, badge: true, sound: true);
    // الاشتراك الافتراضي بموضوع الإشعارات العامة
    await _messaging.subscribeToTopic('general');
  }

  Future<void> subscribeToTopic(String topic) => _messaging.subscribeToTopic(topic);
  Future<void> unsubscribeFromTopic(String topic) => _messaging.unsubscribeFromTopic(topic);

  Future<String?> getToken() => _messaging.getToken();

  /// ملاحظة: إرسال الإشعارات الفعلي (عند إضافة موعد أو نشر آية) يتم من طرف الخادم
  /// عبر Cloud Functions تستمع لتغييرات Firestore (events / prayers / readings)
  /// ثم ترسل عبر FCM إلى الموضوع المناسب. راجع ملف README لمخطط الدوال المقترح.
}
