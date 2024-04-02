import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show BadgeData, AppImages;

class EarnedBadgeProvider extends ChangeNotifier {
  final List<BadgeData> _badges = [
    BadgeData(
      imageUrl:
          "https://hslmsnew.headstartcloud.com/webservice/pluginfile.php/156/badges/badgeimage/3/f3?token=0461c4f8dd1f94f353a77e03fd21bbb3",
      title: 'Erudite',
      subtitle: 'Silver League',
    ),
    BadgeData(
      imageUrl: AppImages.badgeTwo,
      title: 'Chef',
      subtitle: 'Silver League',
    ),
    BadgeData(
      imageUrl: AppImages.badgeThree,
      title: 'Chef',
      subtitle: 'Silver League',
    ),
    BadgeData(
      imageUrl: AppImages.badgeFour,
      title: 'Chef ',
      subtitle: 'Silver League',
    ),
    BadgeData(
      imageUrl: AppImages.badgeOne,
      title: 'Chef ',
      subtitle: 'Silver League',
    ),
    BadgeData(
      imageUrl: AppImages.badgeTwo,
      title: 'Chef ',
      subtitle: 'Silver League',
    ),
  ];

  List<BadgeData> get badges => _badges;
}
