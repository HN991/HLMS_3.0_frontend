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
    return PreferredSize(
      preferredSize: const Size.fromHeight(60.0), // Set the desired height
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColors.grey
                  .withOpacity(0.5), // Border color with slight transparency
              width: 2.0, // Thickness of the border
            ),
          ),
          boxShadow: [
            BoxShadow(
              color:
                  AppColors.black.withOpacity(0.1), // Shadow color with opacity
              spreadRadius: 1,
              blurRadius: 5,
              offset:
                  const Offset(0, 5), // Horizontal and vertical shadow offset
            ),
          ],
        ),
        child: AppBar(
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
                      left: !AppCustomResponsive.isMobileSmall(context)
                          ? 70
                          : 10),
                  height: 35,
                  child: Image.asset(logoUrl),
                ),
          actions: actions,
          iconTheme: IconThemeData(
              color: !AppResponsive.isMobile(context)
                  ? AppColors.black
                  : AppColors.unselectedGrey,
              size: !AppResponsive.isMobile(context) ? null : 29.0),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
