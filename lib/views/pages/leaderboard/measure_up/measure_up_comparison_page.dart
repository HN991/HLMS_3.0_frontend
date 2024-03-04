import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppString,
        AppText,
        LeaderboardResponsive,
        TitleName,
        UserAchievementComparison,
        usersSampleData;

class MeasureUpComparisonPage extends StatelessWidget {
  final VoidCallback onCompareAgainClick;
  final Map<String, dynamic>? selectedUserData;

  const MeasureUpComparisonPage({
    super.key,
    required this.onCompareAgainClick,
    this.selectedUserData,
  });

  Map<String, dynamic> getLoggedUserData(String fullName) {
    // Find the user based on the fullname
    Map<String, dynamic>? user = usersSampleData.firstWhere(
      (user) => user['fullName'] == fullName,
      orElse: () => {},
    );
    return user;
  }

  @override
  Widget build(BuildContext context) {
    // Get data for Sabrina Holmes
    Map<String, dynamic> loggedUserData = getLoggedUserData('Sabrina Holmes');

    final double measureUpComparisonButtonWidth =
        LeaderboardResponsive().getMeasureUpComparisonButtonWidth(context);
    final double leftPadding =
        LeaderboardResponsive().getMeasureUpComparisonLeftPadding(context);

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 8.0,
      ),
      child: Column(
        children: [
          // Compare
          Container(
            height:
                !AppCustomResponsive.isTabletSmall(context) ? 730.0 : 1301.0,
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
                  const Row(
                    children: [
                      TitleName(
                        title: AppString.measureUp,
                        fontStyle: AppText.title_24_7,
                      ),
                    ],
                  ),
                  if (!AppCustomResponsive.isTabletSmall(context))
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 25.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          UserAchievementComparison(
                            userFullName: loggedUserData['fullName'],
                            profilePicUrl: loggedUserData['imageURL'],
                            userLevel: loggedUserData['userLevel'].toString(),
                            firstXpValue: loggedUserData['xp'],
                            secondXpValue: loggedUserData['secondXpVaue'],
                            percentage: loggedUserData['percentage'],
                            userData: loggedUserData,
                          ),

                          // Check if selectedUserData is not null before using it
                          if (selectedUserData != null)
                            UserAchievementComparison(
                              userFullName: selectedUserData!['fullName'],
                              profilePicUrl: selectedUserData!['imageURL'],
                              userLevel:
                                  selectedUserData!['userLevel'].toString(),
                              firstXpValue: selectedUserData!['xp'],
                              secondXpValue: selectedUserData!['secondXpVaue'],
                              percentage: selectedUserData!['percentage'],
                              userData: selectedUserData,
                            ),
                        ],
                      ),
                    ),
                  if (AppCustomResponsive.isTabletSmall(context))
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 25.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          UserAchievementComparison(
                            userFullName: loggedUserData['fullName'],
                            profilePicUrl: loggedUserData['imageURL'],
                            userLevel: loggedUserData['userLevel'].toString(),
                            firstXpValue: loggedUserData['xp'],
                            secondXpValue: loggedUserData['secondXpVaue'],
                            percentage: loggedUserData['percentage'],
                            userData: loggedUserData,
                          ),
                          if (selectedUserData != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: UserAchievementComparison(
                                userFullName: selectedUserData!['fullName'],
                                profilePicUrl: selectedUserData!['imageURL'],
                                userLevel:
                                    selectedUserData!['userLevel'].toString(),
                                firstXpValue: selectedUserData!['xp'],
                                secondXpValue:
                                    selectedUserData!['secondXpVaue'],
                                percentage: selectedUserData!['percentage'],
                                userData: selectedUserData,
                              ),
                            ),
                        ],
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 20.0,
                    ),
                    child: SizedBox(
                      width: measureUpComparisonButtonWidth,
                      child: MaterialButton(
                        color: AppColors.commonBlue,
                        hoverColor: AppColors.denimBlue,
                        highlightColor: AppColors.commonBlue,
                        splashColor: AppColors.transparent,
                        height: 55.0,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.0),
                        ),
                        elevation: 0.0, // Disable the elevation
                        highlightElevation: 0.0,
                        hoverElevation: 0.0,
                        onPressed: onCompareAgainClick,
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
}
