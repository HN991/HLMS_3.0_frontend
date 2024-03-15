import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppResponsive,
        ContentListProvider,
        ContentModuleProgress,
        ContentTimelineTile,
        CourseModuleName;

class ContentList extends StatelessWidget {
  const ContentList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          AppResponsive.isDesktop(context) ? const EdgeInsets.all(16) : null,
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: AppColors.white,
        ),
        borderRadius:
            AppResponsive.isDesktop(context) ? BorderRadius.circular(20) : null,
        color: AppColors.white,
      ),
      height: AppResponsive.isDesktop(context) ? 1000 : 400,
      width: 400,
      child: SizedBox(
        child: Consumer<ContentListProvider>(
          builder: (context, moduleListState, _) {
            final modules = moduleListState.modules;
            return Expanded(
              child: ListView.builder(
                itemCount: modules.length,
                itemBuilder: (BuildContext context, int index) {
                  final module = modules[index];
                  final completedModules = module['modules']!
                      .where((subModule) =>
                          subModule['completiondata']['state'] == 1)
                      .toList();
                  return Container(
                    width: 360,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.grey.withAlpha(200)),
                    ),
                    margin: AppResponsive.isDesktop(context)
                        ? const EdgeInsets.symmetric(vertical: 5)
                        : const EdgeInsets.symmetric(vertical: 3),
                    child: ExpansionTile(
                      collapsedIconColor: Colors.black,
                      shape: const StarBorder(side: BorderSide.none),
                      title: Row(
                        children: [
                          ContentModuleProgress(
                              totalCompleted: completedModules.length,
                              totalContent: module['modules'].length),
                          const SizedBox(
                            width: 30,
                          ),
                          CourseModuleName(
                            moduleId: module['id'],
                            moduleName: module['name'],
                          ),
                        ],
                      ),
                      children: [
                        ContentTimelineTile(modules: module['modules']),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
