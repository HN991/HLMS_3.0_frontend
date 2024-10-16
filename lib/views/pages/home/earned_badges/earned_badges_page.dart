import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, BadgeHeader, HorizontalScrollBadgesPage;

class EarnedBadgesPage extends StatelessWidget {
  const EarnedBadgesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: AppResponsive.isDesktop(context) ? 3 : 2,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: AppColors.transparent,
          ),
          color: AppColors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.all(20.0),
        margin: !AppResponsive.isMobile(context)
            ? const EdgeInsets.only(right: 30, bottom: 15, left: 30)
            : const EdgeInsets.all(20),
        height: 300,
        child: Column(
          children: [
            //badge head text and all view text only visible for web
            if (!AppResponsive.isMobile(context) &&
                !AppResponsive.isTablet(context))
              const BadgeHeader(),
            //call all earned badges in horazontal Widget
            const HorizontalScrollBadgesPage()
          ],
        ),
      ),
    );
  }
}
