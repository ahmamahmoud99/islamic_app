import 'package:flutter/material.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../models/sura_model.dart';
import '../../../../core/theam/text_styles.dart';

class RecentSuraCard extends StatelessWidget {
  final SuraModel sura;
  final VoidCallback onTap;

  const RecentSuraCard({super.key, required this.sura, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        width: 285,
        height: 150,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.primaryGold,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sura.englishName,
                      style: AppTextStyles.title20.copyWith(
                        color: AppColors.darkBg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      sura.arabicName,
                      style: AppTextStyles.body18.copyWith(
                        color: AppColors.darkBg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${sura.versesCount} Verses',
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.darkBg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Image.asset(
              AppAssets.quranCardImg,
              width: 110,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
