import 'package:flutter/material.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theam/text_styles.dart';
import '../../../../../models/sura_model.dart';

class SuraDetailsScreen extends StatelessWidget {
  const SuraDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sura = ModalRoute.of(context)!.settings.arguments as SuraModel;

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text(sura.englishName, style: AppTextStyles.title20),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: .06,
              child: Image.asset(AppAssets.homeBg, fit: BoxFit.cover),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Opacity(
              opacity: .35,
              child: Image.asset(AppAssets.mosqueFooter, fit: BoxFit.fitWidth),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                children: [
                  Text(sura.arabicName, style: AppTextStyles.title24),
                  const SizedBox(height: 14),
                  Expanded(
                    child: ListView.separated(
                      itemCount: sura.verses.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        return Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.darkBg.withOpacity(.55),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.primaryGold,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            '${sura.verses[index]} [${index + 1}]',
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                            style: AppTextStyles.body16.copyWith(height: 1.9),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
