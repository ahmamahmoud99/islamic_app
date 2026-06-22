import 'package:flutter/material.dart';

import '../../../../../core/theam/text_styles.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Radio Tab', style: AppTextStyles.title24)),
    );
  }
}
