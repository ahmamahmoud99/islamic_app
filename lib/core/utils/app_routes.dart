import 'package:flutter/material.dart';

import '../../features/home/presentation/screens/home_layout.dart';
import '../../features/home/quran/presentation/screens/sura_details_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';

abstract class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String suraDetails = '/sura-details';

  static Map<String, WidgetBuilder> routes = {
    splash: (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingScreen(),
    home: (_) => const HomeLayout(),
    suraDetails: (_) => const SuraDetailsScreen(),
  };
}
