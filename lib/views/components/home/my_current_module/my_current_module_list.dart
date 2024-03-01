import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppResponsive,
        MyCurrentModuleData,
        MyCurrentModuleProvider,
        MyCurrentModuleWidget;

class MyCurrentModuleList extends StatelessWidget {
  const MyCurrentModuleList({super.key});

  @override
  Widget build(BuildContext context) {
    final myCurrentModuleProvider =
        Provider.of<MyCurrentModuleProvider>(context);
    List<MyCurrentModuleData> myCurrentModules =
        myCurrentModuleProvider.myCurrentModules;
    return SizedBox(
      //container change to Sizebox
      // color: AppColors.brown,
      height: AppResponsive.isDesktop(context) ? 700 : 600,
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: myCurrentModules.length,
        itemBuilder: (context, index) {
          final myCurrentModule = myCurrentModules[index];
          return MyCurrentModuleWidget(
            moduleId: myCurrentModule.moduleId,
            moduleBadgeName: myCurrentModule.moduleBadgeName,
            title: myCurrentModule.title,
            subtitle: myCurrentModule.subtitle,
            totalModuleCount: myCurrentModule.totalModuleCount,
            completedModuleCount: myCurrentModule.completedModuleCount,
          );
        },
      ),
    );
  }
}
