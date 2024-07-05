import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppResponsive,
        AppString,
        AppText,
        LeaderboardResponsive,
        MeasureUpOpponent,
        MeasureUpUser,
        MultiSliver,
        RoundedUserContainer,
        TitleName,
        Vs;

class MeasureUpMainPage extends StatelessWidget {
  final ScrollController _scrollController;
  final Function(Map<String, dynamic>) onUserListItemClick;
  final List<Map<String, dynamic>> fullUserList;

  const MeasureUpMainPage({
    super.key,
    required ScrollController scrollController,
    required this.onUserListItemClick,
    required this.fullUserList,
  }) : _scrollController = scrollController;

  @override
  Widget build(BuildContext context) {
    final double compareContainerWidth =
        LeaderboardResponsive().getCompareContainerWidth(context);

    final double roundedUserContainerWidth = LeaderboardResponsive()
        .getSelectOpponRoundedUserContainerWidth(context);

    final double selectOpponListRightPadding =
        LeaderboardResponsive().getSelectOpponListRightPadding(context);

    final double selectOpponXpContainerLeftPosition =
        LeaderboardResponsive().getSelectOpponXpContainerLeftPosition(context);

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 8.0,
      ),
      child: Column(
        children: [
          // Compare section
          Container(
            height: compareContainerWidth,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.04),
                  spreadRadius: 0,
                  blurRadius: 3,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 18.0, 3.0, 15.0),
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
                    const Padding(
                      padding: EdgeInsets.only(
                        top: 25.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          MeasureUpUser(
                            profilePicUrl:
                                'https://i.postimg.cc/jqF2gXyV/default-female-user.png',
                            userLevel: '7',
                            userFullName: 'Sabrina Holmes',
                            firstXpValue: 768,
                            secondXpValue: 1000,
                            percentage: 76,
                          ),
                          Vs(),
                          MeasureUpOpponent(),
                        ],
                      ),
                    ),
                  if (AppCustomResponsive.isTabletSmall(context) ||
                      AppCustomResponsive.isMobileLarge(context) ||
                      AppCustomResponsive.isMobileMedium(context) ||
                      AppCustomResponsive.isMobileSmall(context))
                    const Column(
                      children: [
                        MeasureUpUser(
                          profilePicUrl:
                              'https://i.postimg.cc/jqF2gXyV/default-female-user.png',
                          userLevel: '7',
                          userFullName: 'Sabrina Holmes',
                          firstXpValue: 768,
                          secondXpValue: 1000,
                          percentage: 76,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 18.0),
                              child: Vs(),
                            ),
                            MeasureUpOpponent(),
                          ],
                        ),
                      ],
                    ),
                ]),
              ),
            ),
          ),

          // Select opponent section
          Container(
            height: 70.0,
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.04),
                  spreadRadius: 0,
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 12.0, 3.0, 28.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: TitleName(
                  title: AppString.selectOpponent,
                  fontStyle: !AppResponsive.isMobile(context)
                      ? AppText.title_24_7
                      : AppText.title_20_7,
                ),
              ),
            ),
          ),

          // User list
          Container(
            height: 330.0,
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
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.only(
                right: selectOpponListRightPadding,
                bottom: 15.0,
              ),
              child: Scrollbar(
                thumbVisibility: true,
                thickness: 4.0,
                controller: _scrollController,
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    MultiSliver(
                      children: <Widget>[
                        SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              // Filter out the logged user with the name "Sabrina Holmes" from the usersSampleData list
                              List<Map<String, dynamic>> filteredUserList =
                                  fullUserList
                                      .where((user) =>
                                          user['fullName'].toLowerCase() !=
                                          'sabrina holmes')
                                      .toList();

                              int itemNumber = index + 1;
                              Map<String, dynamic> userData =
                                  filteredUserList[index];

                              return InkWell(
                                onTap: () {
                                  // Pass the selected user data to the callback
                                  onUserListItemClick(userData);
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 15.0),
                                      child: SizedBox(
                                        width: 30.0,
                                        height: 20.0,
                                        child: FittedBox(
                                          child: Text(
                                            '$itemNumber',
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
                                      fullName: userData['fullName'],
                                      showArrow: false,
                                      xpContainerLeftPosition:
                                          selectOpponXpContainerLeftPosition,
                                      roundedUserContainerBottomPadding: 9.0,
                                      xpValue: userData['xp'],
                                      userImageURL: userData['imageURL'],
                                      applyHoverEffect: true,
                                    )
                                  ],
                                ),
                              );
                            },
                            childCount: 20, // item count
                          ),
                        ),
                      ],
                    ),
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
