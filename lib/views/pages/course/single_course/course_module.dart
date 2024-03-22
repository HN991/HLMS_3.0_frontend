import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        ModuleContainer,
        courseModuleSampleData,
        CoursePageResponsive;

class CourseModule extends StatelessWidget {
  final VoidCallback onPressed;
  const CourseModule({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width =
        CoursePageResponsive().getModuleContainerWidth(context);
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
        child: Container(
          width: width,
          color: AppColors.backgroundGrey,
          child: ListView.builder(
            itemCount: 1,
            itemBuilder: (BuildContext context, int index) {
              return ModuleContainer(
                onPressed: onPressed,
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
