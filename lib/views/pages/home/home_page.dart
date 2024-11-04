import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AllCoursesPage,
        AppColors,
        AppFutureBuilder,
        AppProviders,
        AppResponsive,
        AppString,
        AppText,
        CoursesPage,
        EarnedBadgesPage,
        GreetingWithName,
        HomeResponsive,
        MilestonePage,
        MyCoursePage,
        MyCurrentModulePage,
        MyProgressBarPage,
        NotificationPage,
        ProfileCard,
        SocialPostProvider,
        SocialPostTile,
        UpcomingDeadlinesPage,
        UserProvider;

class HomePage extends StatefulWidget {
  final Function(int) updateSelectedIndex;
  final int? courseId;
  final String? fullName;
  final Function(int, String?) onCourseIdChanged;
  final Function(int) onMilestoneIdChanged;

  const HomePage({
    super.key,
    required this.updateSelectedIndex,
    this.courseId,
    this.fullName,
    required this.onCourseIdChanged,
    required this.onMilestoneIdChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool loadAllCourseWindow = false;
  bool loadCourseWindow = false;
  bool loadMilestoneWindow = false;
  bool coursesPageLoaded = false;
  bool milestonePageLoaded = false;
  int? courseId;
  String? fullName;

  void updateSelectedIndex(int index) {
    widget.updateSelectedIndex(index);
  }

  void toggleLoadAllCourseWindow() {
    setState(() {
      loadAllCourseWindow = !loadAllCourseWindow;
      if (loadAllCourseWindow) {
        updateSelectedIndex(1);
      }
    });
  }

  void toggleLoadCourseWindow(int courseId, String? fullName) {
    setState(() {
      this.courseId = courseId;
      this.fullName = fullName;
      if (!loadCourseWindow) {
        loadCourseWindow = true;
        coursesPageLoaded = true;
        updateSelectedIndex(1);
        widget.onCourseIdChanged(courseId, fullName);
      }
    });
  }

  void toggleLoadMilestoneWindow(int courseId) {
    setState(() {
      this.courseId = courseId;
      if (!loadMilestoneWindow) {
        loadMilestoneWindow = true;
        milestonePageLoaded = true;
        updateSelectedIndex(4);
        widget.onMilestoneIdChanged(courseId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var socialPostProvider = Provider.of<SocialPostProvider>(context);
    final double socialWallHeight = HomeResponsive().socialWallHeight(context);
    final double socialWallWidth = HomeResponsive().socialWallWidth(context);
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: Scaffold(
        body: !loadAllCourseWindow
            ? (!loadMilestoneWindow
                ? (!loadCourseWindow
                    ? Container(
                        color: AppColors.antiflashWhite,
                        child: Padding(
                          padding: !AppResponsive.isMobile(context)
                              ? const EdgeInsets.only(
                                  top: 30, left: 16, right: 60)
                              : const EdgeInsets.only(top: 10, left: 15),
                          child: CustomScrollView(
                            slivers: [
                              SliverFillRemaining(
                                hasScrollBody: false,
                                child: Column(
                                  children: [
                                    Builder(builder: (context) {
                                      final userProvider =
                                          Provider.of<UserProvider>(context);
                                      return AppFutureBuilder(
                                        fetchData: () =>
                                            userProvider.fetchUserData(),
                                        successBuilder: () {
                                          return GreetingWithName(
                                            firstName: userProvider.firstName,
                                          );
                                        },
                                        errorBuilder: (error) =>
                                            Text('Error: $error'),
                                        loadingIndicatorHeight: 43.0,
                                      );
                                    }),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Container(
                                      padding: !AppResponsive.isMobile(context)
                                          ? const EdgeInsets.all(16.0)
                                          : const EdgeInsets.only(bottom: 16),
                                      decoration: BoxDecoration(
                                          color: AppColors.backgroundGrey,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            flex: 4,
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                  top: 16.0),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                gradient:
                                                    AppColors.linearGradient4,
                                              ),
                                              //Profile , Earned badges section
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    flex: 2,
                                                    child: SizedBox(
                                                      height: AppResponsive
                                                              .isDesktop(
                                                                  context)
                                                          ? 350
                                                          : AppResponsive
                                                                  .isTablet(
                                                                      context)
                                                              ? 645
                                                              : 610,
                                                      // user profile card
                                                      child:
                                                          const ProfileCard(),
                                                    ),
                                                  ),
                                                  //user earned badges only show in web
                                                  if (!AppResponsive.isMobile(
                                                          context) &&
                                                      !AppResponsive.isTablet(
                                                          context))
                                                    const EarnedBadgesPage()
                                                ],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          //Upcomming Course
                                          if (!AppResponsive.isMobile(
                                                  context) &&
                                              !AppResponsive.isTablet(context))
                                            Expanded(
                                              flex: 2,
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(8),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  // color: const Color.fromRGBO(243, 246, 255, 1),
                                                ),
                                                height: 390,
                                                child:
                                                    const UpcomingDeadlinesPage(),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    if (AppResponsive.isMobile(context) ||
                                        AppResponsive.isTablet(context))
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(right: 10),
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            // color: const Color.fromRGBO(243, 246, 255, 1),
                                          ),
                                          height: 390,
                                          child: const UpcomingDeadlinesPage(),
                                        ),
                                      ),
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    //current course list
                                    Expanded(
                                      child: MyCoursePage(
                                        onPressed: () {
                                          toggleLoadAllCourseWindow();
                                        },
                                        onTapped: (courseId, fullName) {
                                          toggleLoadCourseWindow(
                                              courseId, fullName!);
                                        },
                                        onTappedLearningPath: (courseId) {
                                          toggleLoadMilestoneWindow(courseId);
                                        },
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    //My Current module and my progress
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            // height: 750,
                                            // margin: const EdgeInsets.symmetric(horizontal: 10),
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    AppResponsive.isMobile(
                                                            context)
                                                        ? 2
                                                        : 10),
                                            // color: Colors.pink,
                                            child: const MyCurrentModulePage(),
                                          ),
                                        ),
                                        SizedBox(
                                          width: AppResponsive.isMobile(context)
                                              ? 10
                                              : 20,
                                        ),
                                        // My Progress chart
                                        if (!AppResponsive.isMobile(context) &&
                                            !AppResponsive.isTablet(context))
                                          Expanded(
                                            flex: 5,
                                            child: Container(
                                              height: 750,
                                              // margin: const EdgeInsets.only(),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: AppColors.backgroundGrey,
                                                // color: const Color.fromRGBO(243, 246, 255, 1),
                                              ),
                                              child: const MyProgressBarPage(),
                                            ),
                                          ),
                                      ],
                                    ),
                                    if (AppResponsive.isMobile(context) ||
                                        AppResponsive.isTablet(context))
                                      const MyProgressBarPage(),
                                    //social wall and notificaton
                                    if (!AppResponsive.isMobile(context) &&
                                        !AppResponsive.isTablet(context))
                                      Container(
                                        padding: const EdgeInsets.all(16),
                                        margin: const EdgeInsets.only(top: 20),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              flex: 3,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: AppColors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                padding: const EdgeInsets.only(
                                                    right: 50, left: 20),
                                                height: 1000,
                                                child: Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              16.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        // crossAxisAlignment:
                                                        //     CrossAxisAlignment.start,
                                                        children: [
                                                          const Text(
                                                            AppString
                                                                .socialWall,
                                                            style: AppText
                                                                .title_22_7,
                                                          ),
                                                          Text(
                                                            AppString
                                                                .goToSocialWall,
                                                            style: AppText
                                                                .title_16_7
                                                                .copyWith(
                                                                    color: AppColors
                                                                        .blue),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: socialWallWidth,
                                                      height: socialWallHeight,
                                                      child: ListView.builder(
                                                        itemCount: 2,
                                                        itemBuilder:
                                                            (context, index) {
                                                          var socialPost =
                                                              socialPostProvider
                                                                      .socialPostList[
                                                                  index];

                                                          return SocialPostTile(
                                                            userFirstName:
                                                                socialPost
                                                                    .userFirstName,
                                                            userLastName:
                                                                socialPost
                                                                    .userLastName,
                                                            userProfilePicURL:
                                                                'https://i.postimg.cc/d1Sq7H4q/male-user-01.png',
                                                            replyUserCount:
                                                                socialPost
                                                                    .replyUserCount
                                                                    .toString(),
                                                            postBody: socialPost
                                                                .postBody,
                                                            commentCount:
                                                                socialPost
                                                                    .commentCount
                                                                    .toString(),
                                                            hoursAgo: socialPost
                                                                .hoursAgo
                                                                .toString(),
                                                            likeCount:
                                                                socialPost
                                                                    .likeCount
                                                                    .toString(),
                                                            postBodyImage:
                                                                'https://i.postimg.cc/cCrc5758/social-Wall-Post.jpg',
                                                            postDate: socialPost
                                                                .postDate,
                                                          );
                                                        },
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 20,
                                            ),
                                            //notification
                                            Expanded(
                                              flex: 1,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: AppColors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                height: 1000,
                                                child: Column(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              16.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          const Text(
                                                            AppString
                                                                .notification,
                                                            style: AppText
                                                                .title_22_7,
                                                          ),
                                                          Text(
                                                            AppString.viewAll,
                                                            style: AppText
                                                                .title_16_7
                                                                .copyWith(
                                                              color: AppColors
                                                                  .blue,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      height: 10,
                                                    ),
                                                    const Expanded(
                                                      child: NotificationPage(),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      )
                    : CoursesPage(
                        courseId: courseId ?? 0,
                        fullName: fullName,
                      ))
                : MilestonePage(filterId: courseId!))
            : const AllCoursesPage(),
      ),
    );
  }
}
