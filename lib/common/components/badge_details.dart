import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppCustomResponsive, AppResponsive, AppText;

class BadgeDetails extends StatelessWidget {
  final String badgeTitle;
  final String badgeSubTitle;
  final double badgeDetailsTopPadding;
  final Color badgeTitleColor;
  final Color badgeSubTitleColor;
  final bool? enableGesture; // To show clipped badge details in full

  const BadgeDetails({
    super.key,
    required this.badgeTitle,
    required this.badgeSubTitle,
    required this.badgeDetailsTopPadding,
    required this.badgeTitleColor,
    required this.badgeSubTitleColor,
    this.enableGesture,
  });

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    return enableGesture == true
        ? Tooltip(
            message: '$badgeTitle - $badgeSubTitle',
            child: GestureDetector(
              child: _buildBadgeDetails(isMobileTab),
            ),
          )
        : _buildBadgeDetails(isMobileTab);
  }

  Widget _buildBadgeDetails(bool isMobileTab) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: badgeDetailsTopPadding),
          child: Text(
            badgeTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: !isMobileTab
                ? AppText.title_14_7.copyWith(color: badgeTitleColor)
                : AppText.title_12_7.copyWith(color: badgeTitleColor),
          ),
        ),
        Text(
          badgeSubTitle,
          style: !isMobileTab
              ? AppText.title_12_4.copyWith(color: badgeSubTitleColor)
              : AppText.title_11_3.copyWith(color: badgeSubTitleColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
