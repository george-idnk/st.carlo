import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// اللغة الافتراضية العربية (RTL) مع دعم الإنجليزية مستقبلاً
class LocaleProvider extends ChangeNotifier {
  static const _key = 'locale_code';
  Locale _locale = const Locale('ar');
  Locale get locale => _locale;

  LocaleProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved != null) _locale = Locale(saved);
    notifyListeners();
  }

  Future<void> setLocale(String code) async {
    _locale = Locale(code);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, code);
  }
}
