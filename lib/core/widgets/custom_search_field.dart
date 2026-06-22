import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../theam/text_styles.dart';

class CustomSearchField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;

  const CustomSearchField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTextStyles.body16.copyWith(color: AppColors.primaryGold),
        cursorColor: AppColors.primaryGold,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTextStyles.body16.copyWith(
            color: AppColors.primaryGold.withOpacity(.7),
          ),
          prefixIcon: const Icon(Icons.search, color: AppColors.primaryGold),
          filled: true,
          fillColor: AppColors.darkBg.withOpacity(.25),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.primaryGold,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.primaryGold,
              width: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}
