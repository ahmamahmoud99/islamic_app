import 'package:flutter/material.dart';

import '../../../../../core/theam/text_styles.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Hadith Tab', style: AppTextStyles.title24)),
    );
  }
}
