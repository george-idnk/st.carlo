import 'package:flutter/material.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.church_outlined), label: 'الرئيسية'),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), label: 'الروزنامة'),
        BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), label: 'القراءات'),
        BottomNavigationBarItem(icon: Icon(Icons.volunteer_activism_outlined), label: 'الصلوات'),
        BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'الإعدادات'),
      ],
    );
  }
}
