import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppText;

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
    return enableGesture == true
        ? Tooltip(
            message: '$badgeTitle - $badgeSubTitle',
            child: GestureDetector(
              child: _buildBadgeDetails(),
            ),
          )
        : _buildBadgeDetails();
  }

  Widget _buildBadgeDetails() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: badgeDetailsTopPadding),
          child: Text(
            badgeTitle,
            maxLines: 1,
            overflow: TextOverflow.clip,
            style: AppText.title_14_7.copyWith(color: badgeTitleColor),
          ),
        ),
        Tooltip(
          message: badgeSubTitle,
          child: Text(
            badgeSubTitle,
            style: AppText.title_12_4.copyWith(color: badgeSubTitleColor),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
