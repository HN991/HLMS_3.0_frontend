import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show MyCourseList, MyCourseProvider;

class MyCurrentCouresPage extends StatelessWidget {
  const MyCurrentCouresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyCourseProvider(),
      child: const Center(
        child: MyCourseList(),
      ),
    );
  }
}
