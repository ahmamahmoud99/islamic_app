import 'package:flutter/material.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../core/theam/text_styles.dart';
import '../../domain/onboarding_model.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingModel model;

  const OnboardingPageItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Image.asset(AppAssets.islamiLogo, height: 90),
            const SizedBox(height: 20),
            Expanded(child: Image.asset(model.image, fit: BoxFit.contain)),
            const SizedBox(height: 16),
            Text(
              model.title,
              textAlign: TextAlign.center,
              style: AppTextStyles.title24,
            ),
            const SizedBox(height: 12),
            Text(
              model.description,
              textAlign: TextAlign.center,
              style: AppTextStyles.body16,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
