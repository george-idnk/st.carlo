import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'app.dart';
import 'firebase_options.dart';
import 'services/messaging_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // يتم التعامل مع فشل الاتصال بـ Firebase بأمان حتى يعمل التطبيق ويُثبَّت
  // على الهاتف قبل ربط مشروع Firebase الحقيقي (راجع README لخطوات الربط).
  // بعد الربط، ستعمل الروزنامة والصلوات وطلبات الصلاة والإشعارات فعلياً.
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await MessagingService().initialize();
  } catch (e) {
    debugPrint('تحذير: لم يتم ربط Firebase بعد — التطبيق يعمل بدون بيانات حية. $e');
  }

  runApp(const MelkiteChurchApp());
}
