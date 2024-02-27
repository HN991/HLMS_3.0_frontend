import 'package:flutter/widgets.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppImages,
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
                  const TitleName(
                    title: AppString.topEmployees,
                    fontStyle: AppText.title_30_7,
                  ),
                  const SizedBox(width: 6.0),
                  Image.asset(
                    AppImages.trophy,
                    width: 34.0,
                    height: 34.0,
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
