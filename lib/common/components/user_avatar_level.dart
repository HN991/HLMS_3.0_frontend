import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show Avatar, UserLevel;

class UserAvatarLevel extends StatelessWidget {
  final String profilePicUrl;
  final double profilePicSize;
  final Color? profilePicBgColor;
  final double userLevelSides;
  final String userLevel;
  final double userLevelsize;
  final TextStyle userLevelFontSize;
  final double? shapeBoarderWidth;

  const UserAvatarLevel({
    super.key,
    required this.profilePicUrl,
    required this.profilePicSize,
    this.profilePicBgColor,
    required this.userLevelSides,
    required this.userLevel,
    required this.userLevelsize,
    required this.userLevelFontSize,
    this.shapeBoarderWidth = 1.5,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(1.0),
          child: Avatar(
            imgUrl: profilePicUrl,
            size: profilePicSize,
            bgColor: profilePicBgColor,
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: UserLevel(
            sides: userLevelSides,
            level: userLevel,
            size: userLevelsize,
            fontSize: userLevelFontSize,
            shapeBoarderWidth: shapeBoarderWidth,
          ),
        ),
      ],
    );
  }
}
