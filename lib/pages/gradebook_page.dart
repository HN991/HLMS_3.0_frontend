import 'package:flutter/material.dart';
import 'package:hslms/style/app_text.dart';

class GradebookPage extends StatelessWidget {
  const GradebookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Gradebook',
        style: AppText.title16_2,
      ),
    );
  }
}
