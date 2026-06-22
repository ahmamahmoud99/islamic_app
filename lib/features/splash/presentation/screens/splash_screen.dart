import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/utils/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final seenOnboarding = prefs.getBool('seen_onboarding') ?? false;

    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      seenOnboarding ? AppRoutes.home : AppRoutes.onboarding,
    );
  }

  @override
  void initState() {
    super.initState();
    unawaited(_navigate());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.splashBg, fit: BoxFit.cover),
          SafeArea(
            child: Column(
              children: [
                const Spacer(),
                Image.asset(AppAssets.splashLogo, width: 220),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Image.asset(AppAssets.routeLogo, width: 220),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
