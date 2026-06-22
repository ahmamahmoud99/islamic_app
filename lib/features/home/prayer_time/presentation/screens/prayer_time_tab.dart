import 'package:flutter/material.dart';

import '../../../../../core/theam/text_styles.dart';

class PrayerTimeTab extends StatelessWidget {
  const PrayerTimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Prayer Time Tab', style: AppTextStyles.title24),
      ),
    );
  }
}
