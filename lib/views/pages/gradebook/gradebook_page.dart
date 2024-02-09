import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppText;

class GradebookPage extends StatelessWidget {
  const GradebookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Gradebook',
        style: AppText.title_16_6,
      ),
    );
  }
}
