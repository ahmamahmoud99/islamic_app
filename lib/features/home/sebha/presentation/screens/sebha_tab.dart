import 'package:flutter/material.dart';

import '../../../../../core/theam/text_styles.dart';

class SebhaTab extends StatelessWidget {
  const SebhaTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Sebha Tab', style: AppTextStyles.title24)),
    );
  }
}
