import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppCustomResponsive, AppResponsive;

class ToolBar extends StatelessWidget implements PreferredSizeWidget {
  final String logoUrl;
  final List<Widget>? actions;
  const ToolBar({
    super.key,
    required this.logoUrl,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: !AppResponsive.isMobile(context)
          ? AppColors.antiflashWhite
          : AppColors.white,
      elevation: 0.5,
      shadowColor: !AppResponsive.isMobile(context)
          ? AppColors.lavanderLight
          : AppColors.transparent,
      surfaceTintColor: AppColors.antiflashWhite,
      centerTitle: false,
      title: !AppResponsive.isMobile(context)
          ? Container(
              margin: const EdgeInsets.only(left: 10),
              height: 44,
              width: 147,
              child: Image.asset(logoUrl),
            )
          : Container(
              margin: EdgeInsets.only(
                  left: !AppCustomResponsive.isMobileSmall(context) ? 70 : 10),
              height: 35,
              child: Image.asset(logoUrl),
            ),
      actions: actions,
      iconTheme: IconThemeData(
          color: !AppResponsive.isMobile(context)
              ? AppColors.black
              : AppColors.unselectedGrey,
          size: !AppResponsive.isMobile(context) ? null : 29.0),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
