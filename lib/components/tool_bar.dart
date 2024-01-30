import 'package:flutter/material.dart';
import 'package:hslms/config/app_responsive.dart';
import 'package:hslms/style/app_colors.dart';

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
      backgroundColor: AppColors.background,
      elevation: 0.5,
      shadowColor: AppColors.lavanderLight,
      surfaceTintColor: AppColors.background,
      centerTitle: false,
      title: !AppResponsive.isMobile(context)
          ? Container(
              margin: const EdgeInsets.only(left: 10),
              height: 44,
              width: 147,
              child: Image.asset(logoUrl),
            )
          : null,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
