import 'package:flutter/widgets.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        LeaderboardResponsive,
        TitleName,
        topEmployeesSampleDataWidget;

class TopEmployeePage extends StatelessWidget {
  const TopEmployeePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final double height =
        LeaderboardResponsive().getTopEmployeeSectionHeight(context);

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(10.0),
        topRight: Radius.circular(10.0),
      ),
      child: Container(
        color: AppColors.white,
        height: height,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28.0, 28.0, 3.0, 28.0),
          child: Align(
            alignment: Alignment.topLeft,
            child: Column(children: [
              Row(
                children: [
                  TitleName(
                    title: AppString.topEmployees,
                    fontStyle: !AppResponsive.isMobile(context)
                        ? AppText.title_30_7
                        : AppText.title_26_7,
                  ),
                  SizedBox(
                    width: !AppResponsive.isMobile(context) ? 6.0 : 4.0,
                  ),
                  Image.asset(
                    AppImages.trophy,
                    width: !AppResponsive.isMobile(context) ? 34.0 : 30.0,
                    height: !AppResponsive.isMobile(context) ? 34.0 : 30.0,
                  ),
                ],
              ),
              if (!(AppCustomResponsive.isTabletSmall(context) ||
                  AppCustomResponsive.isMobileLarge(context) ||
                  AppCustomResponsive.isMobileMedium(context) ||
                  AppCustomResponsive.isMobileSmall(context)))
                Padding(
                  padding: const EdgeInsets.only(
                    top: 10.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      topEmployeesSampleDataWidget('2'),
                      topEmployeesSampleDataWidget('1'),
                      topEmployeesSampleDataWidget('3'),
                    ],
                  ),
                ),
              if (AppCustomResponsive.isTabletSmall(context) ||
                  AppCustomResponsive.isMobileLarge(context) ||
                  AppCustomResponsive.isMobileMedium(context) ||
                  AppCustomResponsive.isMobileSmall(context))
                Padding(
                  padding: const EdgeInsets.only(
                    top: 10.0,
                  ),
                  child: Column(
                    children: [
                      topEmployeesSampleDataWidget('1'),
                      topEmployeesSampleDataWidget('2'),
                      topEmployeesSampleDataWidget('3'),
                    ],
                  ),
                )
            ]),
          ),
        ),
      ),
    );
  }
}
