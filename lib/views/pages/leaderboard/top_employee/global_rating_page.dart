import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppResponsive,
        AppString,
        AppText,
        LeaderboardResponsive,
        RoundedUserContainer,
        TitleName,
        usersSampleData;

class GlobalRatingPage extends StatelessWidget {
  const GlobalRatingPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Find the index of logged user "Sabrina Holmes" from the user sample data list
    int isLoggedUserIndex = usersSampleData
        .indexWhere((user) => user['fullName'] == 'Sabrina Holmes');

    final double roundedUserContainerWidth =
        LeaderboardResponsive().getRoundedUserContainerWidth(context);
    final double xpContainerLeftPosition =
        LeaderboardResponsive().getXpContainerLeftPosition(context);

    return Padding(
      padding: !AppResponsive.isDesktop(context)
          ? const EdgeInsets.only(bottom: 8.0)
          : const EdgeInsets.only(bottom: 0.0),
      child: Column(
        children: [
          Container(
            color: AppColors.white,
            height: 70.0,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28.0, 18.0, 3.0, 0.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: Column(children: [
                  Row(
                    children: [
                      TitleName(
                        title: AppString.globalRating,
                        fontStyle: !AppResponsive.isMobile(context)
                            ? AppText.title_24_7
                            : AppText.title_20_7,
                      )
                    ],
                  ),
                ]),
              ),
            ),
          ),

          // Global rating user list
          Container(
            color: AppColors.white,
            height: AppResponsive.isDesktop(context) ? 730.0 : 370.0,
            child: Scrollbar(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SizedBox(
                  height: AppResponsive.isDesktop(context) ? 730.0 : 370.0,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: 20,
                    itemBuilder: (context, index) {
                      int itemNumber = index + 1;

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 15.0),
                            child: SizedBox(
                              width: 30.0,
                              height: 20.0,
                              child: FittedBox(
                                child: Text(
                                  '$itemNumber', // Display the item number
                                  style: AppText.title_14_7.copyWith(
                                    color: AppColors.spaceCadet,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          RoundedUserContainer(
                            roundedUserContainerWidth:
                                roundedUserContainerWidth,
                            fullName: usersSampleData[index]['fullName'],
                            showArrow: true,
                            xpContainerLeftPosition: xpContainerLeftPosition,
                            roundedUserContainerBottomPadding: 17.0,
                            xpValue: usersSampleData[index]['xp'],
                            userImageURL: usersSampleData[index]['imageURL'],
                            specialBackgoundColor: AppColors.titanWhite,
                            originalIndex:
                                index, // Pass the current index as originalIndex
                          )
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          // User
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.04),
                  spreadRadius: 0,
                  blurRadius: 3,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
              child: Container(
                height: 97,
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: AppColors.lavanderLight,
                      width: 1.0,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 15.0),
                      child: SizedBox(
                        width: 30.0,
                        height: 20.0,
                        child: FittedBox(
                          child: Text(
                            '${isLoggedUserIndex + 1}',
                            style: AppText.title_14_7.copyWith(
                              color: AppColors.spaceCadet,
                            ),
                          ),
                        ),
                      ),
                    ),
                    RoundedUserContainer(
                      roundedUserContainerWidth: roundedUserContainerWidth,
                      fullName: usersSampleData[isLoggedUserIndex]['fullName'],
                      showArrow: true,
                      xpContainerLeftPosition: xpContainerLeftPosition,
                      roundedUserContainerBottomPadding: 0.0,
                      xpValue: usersSampleData[isLoggedUserIndex]['xp'],
                      userImageURL: usersSampleData[isLoggedUserIndex]
                          ['imageURL'],
                      specialBackgoundColor: AppColors.twilightBlue,
                      originalIndex: isLoggedUserIndex,
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
