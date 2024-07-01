import 'package:flutter/material.dart';

import 'package:timeline_tile/timeline_tile.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, ContentName;

class ContentTimeLineTile extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  final int completionState;
  final String? activityName;
  final Function() onPressed;

  const ContentTimeLineTile({
    super.key,
    required this.isFirst,
    required this.isLast,
    required this.completionState,
    required this.activityName,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: TimelineTile(
        isFirst: isFirst,
        isLast: isLast,
        alignment: TimelineAlign.manual,
        lineXY: 0.1,
        beforeLineStyle: LineStyle(
          color:
              completionState == 1 ? AppColors.green : AppColors.antiflashWhite,
        ),
        afterLineStyle: LineStyle(
          color:
              completionState == 1 ? AppColors.green : AppColors.antiflashWhite,
        ),
        indicatorStyle: IndicatorStyle(
          color:
              completionState == 1 ? AppColors.green : AppColors.antiflashWhite,
          width: 25,
          padding: const EdgeInsets.all(8),
          iconStyle: IconStyle(
            iconData: completionState == 1 ? Icons.done : Icons.lock,
            color: completionState == 1 ? AppColors.white : AppColors.grey,
          ),
        ),
        endChild: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ContentName(
            name: Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: onPressed,
                  child: Text(
                    activityName ?? '',
                    style: AppText.title_16_4.copyWith(color: AppColors.black),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
