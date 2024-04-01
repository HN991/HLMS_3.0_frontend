import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show MyCurrentModuleData;

class MyCurrentModuleProvider extends ChangeNotifier {
  final List<MyCurrentModuleData> moduleInfo = [
    MyCurrentModuleData(
      moduleId: 12,
      moduleBadgeName: 'Catcher',
      title: 'Common Problems Associated with software',
      subtitle: 'Why is time necessary?',
      completedModuleCount: 3,
      totalModuleCount: 5,
    ),
    MyCurrentModuleData(
      moduleId: 11,
      moduleBadgeName: 'Sage',
      title: 'Consistency Models',
      subtitle: 'Learn What a consistency model is',
      completedModuleCount: 5,
      totalModuleCount: 5,
    ),
    MyCurrentModuleData(
      moduleId: 10,
      moduleBadgeName: 'Racer',
      title: 'Consensus',
      subtitle: 'Learn about distributed consensus.',
      completedModuleCount: 5,
      totalModuleCount: 5,
    ),

    // Add more moduleInfo as needed
  ];

  List<MyCurrentModuleData> get myCurrentModules => moduleInfo;
}
