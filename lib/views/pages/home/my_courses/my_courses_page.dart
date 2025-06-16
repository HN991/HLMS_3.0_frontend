import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppResponsive,
        AppString,
        AppText,
        MainTabBar,
        MostPopularCoursesPage,
        MyCurrentCouresPage,
        MyLearningPathPage,
        MyRecentCoursesPage,
        TitleName;

class MyCoursePage extends StatefulWidget {
  final void Function() onPressed;
  final void Function(int, String?) onTapped;
  final void Function(int, String) onTappedLearningPath;

  const MyCoursePage(
      {super.key,
      required this.onPressed,
      required this.onTapped,
      required this.onTappedLearningPath});

  @override
  State<MyCoursePage> createState() => _MyCoursePageState();
}

class _MyCoursePageState extends State<MyCoursePage>
    with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //title
            const TitleName(
                title: AppString.courses, fontStyle: AppText.title_24_7),
            //tooglebutton
            if (!AppResponsive.isMobile(context) &&
                !AppResponsive.isTablet(context))
              Expanded(
                child: MainTabBar(
                  tabContainerWidth: 660,
                  tabController: _tabController,
                  tabOneName: AppString.recent,
                  tabTwoName: AppString.enrolled,
                  tabThreeName: AppString.mostPopular,
                  tabFourName: AppString.learningPath,
                  tabOneNameWidth: 101,
                  tabTwoNameWidth: 125,
                  tabThreeNameWidth: 150,
                  tabFourNameWidth: 150,
                  unselectedLabelColor: AppColors.bodyText,
                ),
              ),
            //view all
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: widget.onPressed,
                  child: Text(
                    AppString.viewAllCourses,
                    style: AppText.title_16_5.copyWith(
                      color: AppColors.blue,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        //tooglebutton for mobile
        // const SizedBox(height: 20),
        if (AppResponsive.isMobile(context) || AppResponsive.isTablet(context))
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                MainTabBar(
                  tabContainerWidth: 403,
                  tabController: _tabController,
                  tabOneName: AppString.recent,
                  tabTwoName: AppString.enrolled,
                  tabThreeName: AppString.mostPopular,
                  tabFourName: AppString.learningPath,
                  tabOneNameWidth: 45,
                  tabTwoNameWidth: 53,
                  tabThreeNameWidth: 85,
                  tabFourNameWidth: 89,
                  unselectedLabelColor: AppColors.bodyText,
                  tabFontSize: 14,
                  tabBarHeight: 30,
                ),
              ],
            ),
          ),

        Container(
          // padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            // color: const Color.fromARGB(255, 26, 70, 204),
          ),
          child: Container(
            margin: const EdgeInsets.only(top: 20),
            padding: const EdgeInsets.symmetric(vertical: 10),
            // color: AppColors.white,
            height: 350,
            child: TabBarView(
              controller: _tabController,
              children: [
                MyRecentCoursesPage(onTapped: widget.onTapped),
                MyCurrentCouresPage(onTapped: widget.onTapped),
                MostPopularCoursesPage(onTapped: widget.onTapped),
                MyLearningPathPage(onTapped: widget.onTappedLearningPath),
                // MyRecommendedCoursePage(onTapped: widget.onTapped),
              ],
            ),
          ),
        )
      ],
    );
  }
}
