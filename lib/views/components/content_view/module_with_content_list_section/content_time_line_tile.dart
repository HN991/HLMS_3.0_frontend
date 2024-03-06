import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, ContentName;

class ContentTimeLineTile extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  final bool isPass;
  final bool isCurrent;
  final String name;
  const ContentTimeLineTile({
    super.key,
    required this.isFirst,
    required this.isLast,
    required this.isPass,
    required this.isCurrent,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: TimelineTile(
        isFirst: isFirst,
        isLast: isLast,
        afterLineStyle: LineStyle(
          color: isPass
              ? AppColors.green
              : isCurrent
                  ? AppColors.pink200
                  : AppColors.antiflashWhite,
        ),
        beforeLineStyle: LineStyle(
            color: isPass
                ? AppColors.green
                : isCurrent
                    ? AppColors.green
                    : AppColors.antiflashWhite),
        indicatorStyle: IndicatorStyle(
          // padding: const EdgeInsets.all(4),
          color: isPass
              ? AppColors.green
              : isCurrent
                  ? AppColors.pink200
                  : AppColors.antiflashWhite,
          width: 20,
          iconStyle: IconStyle(
            iconData: isPass
                ? Icons.done
                : isCurrent
                    ? Icons.play_arrow
                    : Icons.lock,
            color: isPass
                ? AppColors.white
                : isCurrent
                    ? AppColors.red
                    : AppColors.grey,
          ),
        ),
        endChild: ContentName(
          name: TextButton(
            onPressed: () {},
            child: Text(name,
                style: AppText.title_16_4.copyWith(color: AppColors.black)),
          ),
        ),
      ),
    );
  }
}
