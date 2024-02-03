import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppText;

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Home Page',
        style: AppText.title16_2,
      ),
    );
  }
}
