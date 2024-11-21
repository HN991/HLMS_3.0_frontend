import 'package:flutter/material.dart';
import 'dart:async' as dart_async;

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppDateTimeFormats,
        AppFutureBuilder,
        AppResponsive,
        AppString,
        CourseApi,
        CourseModule,
        CourseOverview,
        CoursePageResponsive,
        CourseProvider,
        EnrolModel,
        EnrolProvider,
        MainTabBar,
        ProgressBar,
        Timer,
        TitleName,
        courseOverviewSampleData;

class CourseDetailsPage extends StatefulWidget {
  final VoidCallback onPressed;
  final int courseId;
  final String? fullName;
  const CourseDetailsPage({
    super.key,
    required TabController tabController,
    required this.onPressed,
    required this.courseId,
    this.fullName,
  }) : _tabController = tabController;

  final TabController _tabController;

  @override
  State<CourseDetailsPage> createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {
  late ValueNotifier<Duration?> _remainingTimeNotifier;
  late dart_async.Timer? _countdownTimer =
      dart_async.Timer.periodic(Duration.zero, (timer) {});

  @override
  void initState() {
    super.initState();
    _fetchViewCourse();
    _remainingTimeNotifier = ValueNotifier<Duration?>(null);
    _startCountdown();
  }

  Future<void> _fetchViewCourse() async {
    final viewCourseProvider =
        Provider.of<CourseProvider>(context, listen: false);
    await viewCourseProvider.fetchCourseData(
        api: CourseApi.coreCourseViewCourse,
        courseId: widget.courseId,
        forceFetch: true);
  }

  void _startCountdown() {
    final userEnrolProvider =
        Provider.of<EnrolProvider>(context, listen: false);
    userEnrolProvider.fetchEnrolData().then((_) {
      EnrolModel? matchingCourseEnrol;
      for (var enrol in userEnrolProvider.enrols) {
        if (enrol.id == widget.courseId) {
          matchingCourseEnrol = enrol;
          break;
        }
      }
      if (matchingCourseEnrol != null && matchingCourseEnrol.deadline != 0) {
        final DateTime deadline = DateTime.fromMillisecondsSinceEpoch(
            matchingCourseEnrol.deadline * 1000);
        _remainingTimeNotifier.value = deadline.difference(DateTime.now());
        _countdownTimer =
            dart_async.Timer.periodic(const Duration(seconds: 1), (timer) {
          final remainingTime = deadline.difference(DateTime.now());
          if (remainingTime.isNegative) {
            _remainingTimeNotifier.value = Duration.zero;
            timer.cancel();
          } else {
            _remainingTimeNotifier.value = remainingTime;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _remainingTimeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = AppResponsive.isMobile(context);
    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);

    final double mainContainerHeight =
        CoursePageResponsive().getMainContainerHeight(context);
    final TextStyle titleFontSize =
        CoursePageResponsive().getTitleFontSize(context);
    final TextStyle deadlineTitleFontSize =
        CoursePageResponsive().getDeadlineTitleFontSize(context);
    final double progressBarWidth =
        CoursePageResponsive().getProgressBarWidth(context);
    final double tabBarHeight = CoursePageResponsive().getTabBarHeight(context);
    final double timerContainerWidth =
        CoursePageResponsive().getTimerContainerWidth(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: mainContainerHeight,
            color: AppColors.white,
            padding: isMobile
                ? const EdgeInsets.fromLTRB(5, 10, 5, 0)
                : const EdgeInsets.fromLTRB(20, 30, 0, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: TitleName(
                      title: widget.fullName ?? '', fontStyle: titleFontSize),
                ),
                const SizedBox(height: 16.0),
                Builder(builder: (context) {
                  final userEnrolProvider = Provider.of<EnrolProvider>(context);
                  return AppFutureBuilder(
                    fetchData: () => userEnrolProvider.fetchEnrolData(),
                    successBuilder: () {
                      EnrolModel? matchingCourseEnrol;
                      for (var enrol in userEnrolProvider.enrols) {
                        if (enrol.id == widget.courseId) {
                          matchingCourseEnrol = enrol;
                          break;
                        }
                      }

                      if (matchingCourseEnrol != null) {
                        final deadlineFormat = matchingCourseEnrol.deadline == 0
                            ? 0
                            : AppDateTimeFormats.formatTimestampToReadableDate(
                                matchingCourseEnrol.deadline);
                        final deadline = deadlineFormat != 0
                            ? AppDateTimeFormats.formatDate(
                                deadlineFormat.toString(),
                                AppDateTimeFormats.dateEDMMMM)
                            : AppString.noDeadlineProvided;

                        final double progress =
                            matchingCourseEnrol.progress != null &&
                                    matchingCourseEnrol.progress != 0
                                ? matchingCourseEnrol.progress!.toDouble()
                                : 0.0;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: TitleName(
                                title: '${AppString.deadline} $deadline',
                                fontStyle: deadlineTitleFontSize,
                              ),
                            ),
                            SizedBox(height: isMobile ? 5 : 10),
                            ProgressBar(
                              progressBarWidth: progressBarWidth,
                              progressBarHeight: 11,
                              percentage: progress.toDouble(),
                              progressColor: AppColors.mediumGreen,
                              progressBackgroundColor: AppColors.antiflashWhite,
                            ),
                            const SizedBox(height: 16),
                            ValueListenableBuilder<Duration?>(
                              valueListenable: _remainingTimeNotifier,
                              builder: (context, remainingTime, child) {
                                if (remainingTime != null) {
                                  return Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Timer(
                                      remainTime:
                                          _formatDuration(remainingTime),
                                      timerContainerWidth: timerContainerWidth,
                                      timerLinearGradient:
                                          AppColors.linearGradient5,
                                      timerContainerHeight:
                                          isLaptopLarge ? 32 : 28,
                                    ),
                                  );
                                } else {
                                  return const SizedBox(height: 45);
                                }
                              },
                            )
                          ],
                        );
                      } else {
                        return _buildNoEnrolmentView(deadlineTitleFontSize,
                            isLaptopLarge, progressBarWidth);
                      }
                    },
                    errorBuilder: (error) => Text('Error: $error'),
                    loadingIndicatorHeight: AppResponsive.isMobile(context)
                        ? 103.0
                        : AppResponsive.isTablet(context)
                            ? 120
                            : 129.0,
                  );
                }),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: MainTabBar(
                    tabController: widget._tabController,
                    tabOneName: AppString.modules,
                    tabTwoName: AppString.courseOverview,
                    // tabThreeName: AppString.reviews,
                    // tabFourName: AppString.chat,
                    tabContainerWidth: isMobile ? 188 : 300,
                    tabOneNameWidth: isMobile ? 40 : 88,
                    tabTwoNameWidth: isMobile ? 80 : 142,
                    // tabThreeNameWidth: isMobileLarge ? 38 : 74,
                    // tabFourNameWidth: isMobileLarge ? 22 : 48,
                    unselectedLabelColor: AppColors.bodyText,
                    tabBarHeight: tabBarHeight,
                    tabFontSize: isMobile ? 10.0 : 18.0,
                    unselectedBackgroundColor: AppColors.antiflashWhite,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 3.0,
            decoration: const BoxDecoration(
              color: AppColors.lavanderLight,
            ),
          ),
          SizedBox(
            height: isMobile ? MediaQuery.of(context).size.height * 0.56 : 800,
            child: TabBarView(
              viewportFraction: 1,
              controller: widget._tabController,
              children: [
                CourseModule(
                  onPressed: widget.onPressed,
                  courseId: widget.courseId,
                  fullName: widget.fullName,
                ),
                CourseOverview(
                  courseId: widget.courseId,
                  courseOverviewDescription:
                      'Welcome to this course! You will gain essential knowledge and skills through engaging activities such as videos, quizzes, documents etc. Whether you are a beginner or looking to deepen your expertise, this course is designed to support your learning journey. Let us get started!',
                  courseOverviewSampleData: courseOverviewSampleData,
                ),
                // CourseReview(
                //   reviewRate: 5.0,
                //   noOfReviews: 329,
                //   courseReviewDescription:
                //       "Feel free to leave a review once you've successfully completed this course.",
                //   courseReviewSampleData: courseReviewSampleData,
                // ),
                // const Text('Chat')
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoEnrolmentView(TextStyle deadlineTitleFontSize,
      bool isLaptopLarge, double progressBarWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: TitleName(
              title: '${AppString.deadline} -',
              fontStyle: deadlineTitleFontSize),
        ),
        const SizedBox(height: 31),
        ProgressBar(
          progressBarWidth: progressBarWidth,
          progressBarHeight: 11,
          percentage: 0,
          progressColor: AppColors.mediumGreen,
          progressBackgroundColor: AppColors.antiflashWhite,
        ),
        const SizedBox(height: 45),
      ],
    );
  }

  String _formatDuration(Duration duration) {
    final days = duration.inDays;
    final hours = duration.inHours.remainder(24);
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return '${days}d : ${hours}h : ${minutes}m : ${seconds}s';
  }
}
