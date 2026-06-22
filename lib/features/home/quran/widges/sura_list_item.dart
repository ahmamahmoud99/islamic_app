import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../models/sura_model.dart';
import '../../../../core/theam/text_styles.dart';

class SuraListItem extends StatelessWidget {
  final SuraModel sura;
  final VoidCallback onTap;

  const SuraListItem({super.key, required this.sura, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primaryGold, width: 1.2),
              ),
              alignment: Alignment.center,
              child: Text(
                '${sura.index}',
                style: AppTextStyles.body16.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sura.englishName,
                    style: AppTextStyles.body16.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${sura.versesCount} Verses',
                    style: AppTextStyles.body12.copyWith(
                      color: AppColors.primaryGold.withOpacity(.75),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              sura.arabicName,
              style: AppTextStyles.body16.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
