import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show CourseList, CourseSampleProvider;

class CouserListPage extends StatelessWidget {
  const CouserListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ChangeNotifierProvider(
          create: (BuildContext context) {
            return CourseSampleProvider(); // Return the instance of CourseProvider
          },
          child: const CourseList()),
    );
  }
}
