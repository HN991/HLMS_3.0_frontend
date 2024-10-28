import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages;

class Avatar extends StatelessWidget {
  final String imgUrl;
  final double size;
  final dynamic bgColor;
  final bool? showBorder;
  final double? avatarBorderWidth;
  final Color? avatarBorderColor;

  const Avatar({
    super.key,
    required this.imgUrl,
    required this.size,
    this.bgColor,
    this.showBorder,
    this.avatarBorderWidth,
    this.avatarBorderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: showBorder ?? false
            ? Border.all(
                width: avatarBorderWidth ?? 3.0,
                style: BorderStyle.solid,
                color: avatarBorderColor ?? AppColors.white,
              )
            : null,
        color: bgColor is Color ? bgColor : null,
        gradient: bgColor is Gradient ? bgColor : null,
      ),
      child: ClipOval(
          child: imgUrl.isNotEmpty && imgUrl != ''
              ? Image.network(
                  imgUrl,
                  fit: BoxFit.cover,
                )
              : Image.asset(
                  AppImages.defaultAvatar,
                  fit: BoxFit.cover,
                )),
    );
  }
}
