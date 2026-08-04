import 'package:flutter/material.dart';
import '../models/daily_reading.dart';

/// مزود القراءات اليومية - جاهز للربط بمصدر API/Firestore خارجي
/// يعرض حالياً نصاً نائباً (placeholder) حسب اليوم الحالي
class ReadingProvider extends ChangeNotifier {
  DailyReading? _today;
  DailyReading? get today => _today;

  bool isLoading = false;

  ReadingProvider() {
    loadToday();
  }

  Future<void> loadToday() async {
    isLoading = true;
    notifyListeners();
    // TODO: استبدال هذا باستدعاء API الطقس البيزنطي أو مجموعة Firestore "daily_readings"
    await Future.delayed(const Duration(milliseconds: 300));
    _today = DailyReading.placeholder(DateTime.now());
    isLoading = false;
    notifyListeners();
  }
}
