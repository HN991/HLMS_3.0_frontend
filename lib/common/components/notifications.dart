import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppText;

class Notifications extends StatelessWidget {
  final String notificationsCount;
  const Notifications({
    super.key,
    required this.notificationsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Icon(
          Icons.notifications_rounded,
          size: !AppResponsive.isMobile(context) ? 30 : 35,
          color: !AppResponsive.isMobile(context)
              ? null
              : AppColors.unselectedGrey,
        ),
        if (!AppResponsive.isMobile(context))
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: notificationsCount == '0' ? null : AppColors.red,
                shape: BoxShape.circle,
              ),
              child: FittedBox(
                alignment: Alignment.center,
                child: Text(
                  notificationsCount,
                  style: AppText.title_14_7.copyWith(color: AppColors.white),
                ),
              ),
            ),
          )
      ],
    );
  }
}
