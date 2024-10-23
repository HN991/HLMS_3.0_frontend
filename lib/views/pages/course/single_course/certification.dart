import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppFutureBuilder,
        AppImages,
        AppProviders,
        AppResponsive,
        AppString,
        AppText,
        BadgeImage,
        BadgeProvider,
        CoursePageResponsive,
        TitleName;
import 'package:provider/provider.dart';

class Certification extends StatelessWidget {
  final int courseId;
  const Certification({
    super.key,
    required this.courseId,
  });

  @override
  Widget build(BuildContext context) {
    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);
    final double width =
        CoursePageResponsive().getOverviewCertificationWidth(context);
    final double height =
        CoursePageResponsive().getOverviewCertificationHeight(context);
    final double certificateWidth =
        CoursePageResponsive().getCertificateWidth(context);

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 8.0),
          TitleName(
              title: AppString.certification,
              fontStyle: isLaptopLarge
                  ? AppText.title_24_7.copyWith(color: AppColors.spaceCadet)
                  : AppText.title_18_7.copyWith(
                      color: AppColors.spaceCadet,
                    )),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Image.asset(
              AppImages.certificate,
              width: certificateWidth,
              height: isLaptopLarge ? 200.0 : 143.0,
            ),
          ),
          const SizedBox(height: 50.0),
          Text(
            AppString.badgesToBeAchieved,
            style: isLaptopLarge
                ? AppText.title_24_7.copyWith(color: AppColors.spaceCadet)
                : AppText.title_18_7.copyWith(
                    color: AppColors.spaceCadet,
                  ),
          ),
          const SizedBox(height: 0.0),
          MultiProvider(
            providers: AppProviders.getAppProviders(),
            child: SizedBox(
              height: isMobileTab ? 150 : 200,
              child: Builder(
                builder: (context) {
                  final badgeProvider = Provider.of<BadgeProvider>(context);
                  // print(courseProvider.courses);
                  return AppFutureBuilder(
                    fetchData: () async {
                      await badgeProvider.fetchBadgeData();
                    },
                    successBuilder: () {
                      // Filter the badges to include only those with courseid
                      final filteredBadges = badgeProvider.badges
                          .where((badge) => badge.courseid == courseId)
                          .toList();

                      if (filteredBadges.isNotEmpty) {
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: filteredBadges.length,
                          itemBuilder: (context, index) {
                            final badge = filteredBadges[index];

                            return Container(
                              width: isMobileTab
                                  ? AppCustomResponsive.isMobileSmall(context)
                                      ? 110
                                      : 120
                                  : 160,
                              color: AppColors.transparent,
                              margin: const EdgeInsets.all(8),
                              child: Card(
                                borderOnForeground: false,
                                elevation: 0,
                                color: AppColors.transparent,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    BadgeImage(
                                      badgeImage: badge.badgeurl!,
                                      badgeProgress: 100,
                                      badgeWidth: 200,
                                      showBorder: true,
                                    ),
                                    // BadgeDetails(
                                    //   enableGesture: true,
                                    //   badgeDetailsTopPadding: 10,
                                    //   badgeTitle: badge.name,
                                    //   badgeSubTitle: badge.description,
                                    //   badgeSubTitleColor: AppColors.black,
                                    //   badgeTitleColor: AppColors.black,
                                    // ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      } else {
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 2,
                          itemBuilder: (context, index) {
                            return Container(
                              width: isMobileTab ? 120 : 160,
                              color: AppColors.transparent,
                              margin: const EdgeInsets.all(8),
                              child: const Card(
                                borderOnForeground: false,
                                elevation: 0,
                                color: AppColors.transparent,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    BadgeImage(
                                      badgeImage: AppImages.defaultBadge,
                                      badgeProgress: 100,
                                      badgeWidth: 200,
                                      showBorder: true,
                                    ),
                                    // BadgeDetails(
                                    //   enableGesture: true,
                                    //   badgeDetailsTopPadding: 10,
                                    //   badgeTitle: AppString.noBadge,
                                    //   badgeSubTitle: AppString.noBadgeAvailable,
                                    //   badgeSubTitleColor: AppColors.black,
                                    //   badgeTitleColor: AppColors.black,
                                    // ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                    },
                    errorBuilder: (error) => Text('Error: $error'),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
