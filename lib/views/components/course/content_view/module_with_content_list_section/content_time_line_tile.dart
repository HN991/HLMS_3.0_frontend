import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, ContentName;

class ContentTimelineTile extends StatelessWidget {
  final List<dynamic> modules;

  const ContentTimelineTile({super.key, required this.modules});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _buildModuleTiles(modules),
    );
  }

  List<Widget> _buildModuleTiles(List<dynamic> modules) {
    return modules.map((module) {
      if (module == null) {
        return Container(); // or any other fallback widget
      }
      final isLastModule = modules.indexOf(module) == modules.length - 1;
      return SizedBox(
        height: 50,
        child: TimelineTile(
          isFirst: modules.indexOf(module) == 0,
          isLast: isLastModule,
          alignment: TimelineAlign.manual,
          lineXY: 0.1,
          beforeLineStyle: LineStyle(
            color: module['completiondata']['state'] == 1
                ? AppColors.green
                : AppColors.antiflashWhite,
          ),
          afterLineStyle: LineStyle(
            color: module['completiondata']['state'] == 1
                ? AppColors.green
                : AppColors.antiflashWhite,
          ),
          indicatorStyle: IndicatorStyle(
            color: module['completiondata']['state'] == 1
                ? AppColors.green
                : AppColors.antiflashWhite,
            width: 25,
            padding: const EdgeInsets.all(8),
            iconStyle: IconStyle(
              iconData: module['completiondata']['state'] == 1
                  ? Icons.done
                  : Icons.lock,
              color: module['completiondata']['state'] == 1
                  ? AppColors.white
                  : AppColors.grey,
            ),
          ),
          endChild: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ContentName(
                name: TextButton(
                  onPressed: () {
                    // Your onPressed logic here
                  },
                  child: Text(
                    module['name'] ?? '',
                    style: AppText.title_16_4.copyWith(color: AppColors.black),
                  ),
                ),
              )),
        ),
      );
    }).toList();
  }
}
