import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../hadith/presentation/screens/hadith_tab.dart';
import '../../prayer_time/presentation/screens/prayer_time_tab.dart';
import '../../quran/presentation/screens/quran_tab.dart';
import '../../radio/presentation/screens/radio_tab.dart';
import '../../sebha/presentation/screens/sebha_tab.dart';

class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  int currentIndex = 0;

  final List<Widget> tabs = const [
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    RadioTab(),
    PrayerTimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        backgroundColor: AppColors.primaryGold,
        indicatorColor: AppColors.darkBg.withOpacity(.2),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (index) {
          setState(() => currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined, color: AppColors.darkBg),
            selectedIcon: Icon(Icons.menu_book, color: AppColors.darkBg),
            label: 'Quran',
          ),
          NavigationDestination(
            icon: Icon(Icons.article_outlined, color: AppColors.darkBg),
            selectedIcon: Icon(Icons.article, color: AppColors.darkBg),
            label: 'Hadith',
          ),
          NavigationDestination(
            icon: Icon(Icons.touch_app_outlined, color: AppColors.darkBg),
            selectedIcon: Icon(Icons.touch_app, color: AppColors.darkBg),
            label: 'Sebha',
          ),
          NavigationDestination(
            icon: Icon(Icons.radio_outlined, color: AppColors.darkBg),
            selectedIcon: Icon(Icons.radio, color: AppColors.darkBg),
            label: 'Radio',
          ),
          NavigationDestination(
            icon: Icon(Icons.access_time_outlined, color: AppColors.darkBg),
            selectedIcon: Icon(Icons.access_time, color: AppColors.darkBg),
            label: 'Time',
          ),
        ],
      ),
    );
  }
}
