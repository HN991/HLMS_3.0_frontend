import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppText;

class PathwaysPage extends StatelessWidget {
  const PathwaysPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Pathways',
        style: AppText.title_16_6,
      ),
    );
  }
}
