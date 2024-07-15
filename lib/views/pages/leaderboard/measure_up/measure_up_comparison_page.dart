import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppFutureBuilder,
        AppImageUrlModifier,
        AppResponsive,
        AppString,
        AppText,
        LeaderboardModel,
        LeaderboardProvider,
        LeaderboardResponsive,
        TitleName,
        UserAchievementComparison;

class MeasureUpComparisonPage extends StatefulWidget {
  final VoidCallback onCompareAgainClick;
  final Map<String, dynamic>? selectedUserData;

  const MeasureUpComparisonPage({
    super.key,
    required this.onCompareAgainClick,
    this.selectedUserData,
  });

  @override
  State<MeasureUpComparisonPage> createState() =>
      _MeasureUpComparisonPageState();
}

class _MeasureUpComparisonPageState extends State<MeasureUpComparisonPage> {
  late Future<void> _fetchMeasureUpComparisonDataFuture;

  @override
  void initState() {
    super.initState();
    _fetchMeasureUpComparisonDataFuture = _fetchData();
  }

  Future<void> _fetchData() async {
    final measureUpComparisonProvider =
        Provider.of<LeaderboardProvider>(context, listen: false);
    await measureUpComparisonProvider.fetchLeaderboardData(forceFetch: true);
  }

  @override
  Widget build(BuildContext context) {
    final measureUpComparisonProvider =
        Provider.of<LeaderboardProvider>(context, listen: false);

    final double measureUpComparisonButtonWidth =
        LeaderboardResponsive().getMeasureUpComparisonButtonWidth(context);
    final double leftPadding =
        LeaderboardResponsive().getMeasureUpComparisonLeftPadding(context);
    final double height =
        LeaderboardResponsive().getMeasureUpComparisonHeight(context);

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 8.0,
      ),
      child: Column(
        children: [
          // Compare
          Container(
            height: height,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10.0),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.04),
                  spreadRadius: 0,
                  blurRadius: 3,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.fromLTRB(leftPadding, 18.0, 3.0, 15.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: Column(children: [
                  Row(
                    children: [
                      TitleName(
                        title: AppString.measureUp,
                        fontStyle: !AppResponsive.isMobile(context)
                            ? AppText.title_24_7
                            : AppText.title_20_7,
                      ),
                    ],
                  ),
                  if (!(AppCustomResponsive.isTabletSmall(context) ||
                      AppCustomResponsive.isMobileLarge(context) ||
                      AppCustomResponsive.isMobileMedium(context) ||
                      AppCustomResponsive.isMobileSmall(context)))
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 25.0,
                      ),
                      child: Builder(builder: (context) {
                        return AppFutureBuilder(
                          fetchData: () => _fetchMeasureUpComparisonDataFuture,
                          successBuilder: () {
                            final measureUpComparisonUser =
                                measureUpComparisonProvider.leaderboardXps;
                            final userId =
                                measureUpComparisonProvider.getUserId();
                            final userPictureUrl =
                                measureUpComparisonProvider.getUserPictureUrl();
                            final userName =
                                measureUpComparisonProvider.getUserName();
                            final token =
                                measureUpComparisonProvider.getToken();

                            final int isLoggedUserIndex =
                                measureUpComparisonUser.indexWhere(
                                    (user) => user.userid == userId);

                            Widget loggedUserComparison;
                            if (isLoggedUserIndex != -1) {
                              final loggedUserDetails =
                                  measureUpComparisonUser[isLoggedUserIndex];
                              final totalUserXp = loggedUserDetails.xp +
                                  loggedUserDetails.balanceValue;
                              final double progress = double.parse(
                                  loggedUserDetails.progress
                                      .toStringAsFixed(1));
                              final loggedUserDetailsMap =
                                  leaderboardModelToMap(loggedUserDetails);

                              loggedUserComparison = UserAchievementComparison(
                                userFullName: userName!,
                                profilePicUrl: userPictureUrl!,
                                userLevel: loggedUserDetails.lvl,
                                firstXpValue: loggedUserDetails.xp,
                                secondXpValue: totalUserXp,
                                percentage: progress,
                                userData: loggedUserDetailsMap,
                              );
                            } else {
                              // Add 10xp for login
                              loggedUserComparison = UserAchievementComparison(
                                userFullName: userName!,
                                profilePicUrl: userPictureUrl!,
                                userLevel: '1',
                                firstXpValue: 10,
                                secondXpValue: 126,
                                percentage: 8,
                                userData: {
                                  'userid': userId,
                                  'lvl': 1,
                                  'xp': 10,
                                  'balanceValue': 116,
                                  'progress': 8,
                                  'levelName': 'Beginner',
                                },
                              );
                            }

                            final totalOpponentXp =
                                widget.selectedUserData!['xp'] +
                                    widget.selectedUserData!['balanceValue'];

                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                loggedUserComparison,
                                if (widget.selectedUserData != null)
                                  UserAchievementComparison(
                                    userFullName:
                                        widget.selectedUserData!['fullName'],
                                    profilePicUrl:
                                        AppImageUrlModifier.modifyUrl(
                                            widget
                                                .selectedUserData!['imageURL'],
                                            token!),
                                    userLevel: widget.selectedUserData!['lvl']
                                        .toString(),
                                    firstXpValue:
                                        widget.selectedUserData!['xp'],
                                    secondXpValue: totalOpponentXp,
                                    percentage:
                                        widget.selectedUserData!['progress'],
                                    userData: widget.selectedUserData!,
                                  ),
                              ],
                            );
                          },
                          errorBuilder: (error) => Text('Error: $error'),
                          loadingIndicatorHeight: 560.0,
                        );
                      }),
                    ),
                  if (AppCustomResponsive.isTabletSmall(context) ||
                      AppCustomResponsive.isMobileLarge(context) ||
                      AppCustomResponsive.isMobileMedium(context) ||
                      AppCustomResponsive.isMobileSmall(context))
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 25.0,
                      ),
                      child: Builder(builder: (context) {
                        return AppFutureBuilder(
                          fetchData: () => _fetchMeasureUpComparisonDataFuture,
                          successBuilder: () {
                            final measureUpComparisonUser =
                                measureUpComparisonProvider.leaderboardXps;
                            final userId =
                                measureUpComparisonProvider.getUserId();
                            final userPictureUrl =
                                measureUpComparisonProvider.getUserPictureUrl();
                            final userName =
                                measureUpComparisonProvider.getUserName();
                            final token =
                                measureUpComparisonProvider.getToken();

                            final int isLoggedUserIndex =
                                measureUpComparisonUser.indexWhere(
                                    (user) => user.userid == userId);

                            Widget loggedUserComparison;
                            if (isLoggedUserIndex != -1) {
                              final loggedUserDetails =
                                  measureUpComparisonUser[isLoggedUserIndex];
                              final totalUserXp = loggedUserDetails.xp +
                                  loggedUserDetails.balanceValue;
                              final double progress = double.parse(
                                  loggedUserDetails.progress
                                      .toStringAsFixed(1));
                              final loggedUserDetailsMap =
                                  leaderboardModelToMap(loggedUserDetails);

                              loggedUserComparison = UserAchievementComparison(
                                userFullName: userName!,
                                profilePicUrl: userPictureUrl!,
                                userLevel: loggedUserDetails.lvl,
                                firstXpValue: loggedUserDetails.xp,
                                secondXpValue: totalUserXp,
                                percentage: progress,
                                userData: loggedUserDetailsMap,
                              );
                            } else {
                              // Add 10xp for login
                              loggedUserComparison = UserAchievementComparison(
                                userFullName: userName!,
                                profilePicUrl: userPictureUrl!,
                                userLevel: '1',
                                firstXpValue: 10,
                                secondXpValue: 126,
                                percentage: 8,
                                userData: {
                                  'userid': userId,
                                  'lvl': 1,
                                  'xp': 10,
                                  'balanceValue': 116,
                                  'progress': 8,
                                  'levelName': 'Beginner',
                                },
                              );
                            }

                            final totalOpponentXp =
                                widget.selectedUserData!['xp'] +
                                    widget.selectedUserData!['balanceValue'];

                            return Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                loggedUserComparison,
                                if (widget.selectedUserData != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: UserAchievementComparison(
                                      userFullName:
                                          widget.selectedUserData!['fullName'],
                                      profilePicUrl:
                                          AppImageUrlModifier.modifyUrl(
                                              widget.selectedUserData![
                                                  'imageURL'],
                                              token!),
                                      userLevel: widget.selectedUserData!['lvl']
                                          .toString(),
                                      firstXpValue:
                                          widget.selectedUserData!['xp'],
                                      secondXpValue: totalOpponentXp,
                                      percentage:
                                          widget.selectedUserData!['progress'],
                                      userData: widget.selectedUserData!,
                                    ),
                                  ),
                              ],
                            );
                          },
                          errorBuilder: (error) => Text('Error: $error'),
                          loadingIndicatorHeight: 1130.0,
                        );
                      }),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 20.0,
                    ),
                    child: SizedBox(
                      width: measureUpComparisonButtonWidth,
                      child: MaterialButton(
                        color: AppColors.blue,
                        hoverColor: AppColors.denimBlue,
                        highlightColor: AppColors.blue,
                        splashColor: AppColors.transparent,
                        height: 55.0,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.0),
                        ),
                        elevation: 0.0, // Disable the elevation
                        highlightElevation: 0.0,
                        hoverElevation: 0.0,
                        onPressed: widget.onCompareAgainClick,
                        child: Center(
                          child: Text(
                            AppString.compareAgain,
                            style: AppText.title_16_5
                                .copyWith(color: AppColors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> leaderboardModelToMap(LeaderboardModel model) {
    return {
      'userid': model.userid,
      'lvl': model.lvl,
      'xp': model.xp,
      'balanceValue': model.balanceValue,
      'progress': model.progress,
      'levelName': model.levelName,
    };
  }
}
