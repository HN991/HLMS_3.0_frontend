import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, ModuleContainer, courseModuleSampleData;

class CourseModule extends StatelessWidget {
  const CourseModule({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
        child: Container(
          width: 1268,
          height: 861,
          color: AppColors.backgroundGrey,
          child: ListView.builder(
            itemCount: 1,
            itemBuilder: (BuildContext context, int index) {
              return ModuleContainer(
                courseModuleSampleData: courseModuleSampleData,
                totalModuleCount: 5,
                noOfLockLessons: 1,
              );
            },
          ),
        ),
      ),
    );
  }
}
