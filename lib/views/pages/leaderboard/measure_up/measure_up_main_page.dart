import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppFutureBuilder,
        AppImageUrlModifier,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        LeaderboardProvider,
        LeaderboardResponsive,
        MeasureUpOpponent,
        MeasureUpUser,
        MultiSliver,
        RoundedUserContainer,
        TitleName,
        Vs;

class MeasureUpMainPage extends StatefulWidget {
  final ScrollController _scrollController;
  final Function(Map<String, dynamic>) onUserListItemClick;
  final List<Map<String, dynamic>> measureUpUserList;

  const MeasureUpMainPage({
    super.key,
    required ScrollController scrollController,
    required this.onUserListItemClick,
    required this.measureUpUserList,
  }) : _scrollController = scrollController;

  @override
  State<MeasureUpMainPage> createState() => _MeasureUpMainPageState();
}

class _MeasureUpMainPageState extends State<MeasureUpMainPage> {
  late Future<void> _fetchMeasureUpDataFuture;
  List<Map<String, dynamic>> filteredUserList = [];
  int itemCount = 0;

  @override
  void initState() {
    super.initState();
    _fetchMeasureUpDataFuture = _fetchData();
  }

  Future<void> _fetchData() async {
    final measureUpProvider =
        Provider.of<LeaderboardProvider>(context, listen: false);
    await measureUpProvider.fetchLeaderboardData(forceFetch: true);
    // Filter data and update state
    final measureUpUserList = measureUpProvider.leaderboardXps;
    final userId = measureUpProvider.getUserId();

    filteredUserList = measureUpUserList
        .where((user) => user.userid != userId)
        .map((user) => {
              'userid': user.userid,
              'xp': user.xp,
              'balanceValue': user.balanceValue,
              'progress': user.progress,
              'lvl': user.lvl,
              'fullName': user.name,
              'imageURL': user.userpic,
              'levelName': user.levelName
            })
        .toList();
    itemCount = filteredUserList.length < 20 ? filteredUserList.length : 20;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final measureUpProvider = Provider.of<LeaderboardProvider>(context);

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
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 25.0,
                      ),
                      child: Builder(builder: (context) {
                        return AppFutureBuilder(
                          fetchData: () => _fetchMeasureUpDataFuture,
                          successBuilder: () {
                            final measureUpUser =
                                measureUpProvider.leaderboardXps;

                            final userId = measureUpProvider.getUserId();
                            final userPictureUrl =
                                measureUpProvider.getUserPictureUrl();
                            final userName = measureUpProvider.getUserName();

                            final int isLoggedUserIndex = measureUpUser
                                .indexWhere((user) => user.userid == userId);

                            if (isLoggedUserIndex != -1) {
                              final loggedUserDetails =
                                  measureUpUser[isLoggedUserIndex];
                              final totalXp = loggedUserDetails.xp +
                                  loggedUserDetails.balanceValue;
                              final double progress = double.parse(
                                  loggedUserDetails.progress
                                      .toStringAsFixed(1));

                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  MeasureUpUser(
                                    profilePicUrl: userPictureUrl ??
                                        AppImages.defaultFemaleUser,
                                    userLevel: loggedUserDetails.lvl,
                                    userFullName: userName!,
                                    firstXpValue: loggedUserDetails.xp,
                                    secondXpValue: totalXp,
                                    percentage: progress,
                                  ),
                                  const Vs(),
                                  const MeasureUpOpponent(),
                                ],
                              );
                            } else {
                              // Add 10xp for login
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  MeasureUpUser(
                                    profilePicUrl: userPictureUrl ??
                                        AppImages.defaultFemaleUser,
                                    userLevel: '1',
                                    userFullName: userName!,
                                    firstXpValue: 10,
                                    secondXpValue: 126,
                                    percentage: 8,
                                  ),
                                  const Vs(),
                                  const MeasureUpOpponent(),
                                ],
                              );
                            }
                          },
                          errorBuilder: (error) => Text('Error: $error'),
                        );
                      }),
                    ),
                  if (AppCustomResponsive.isTabletSmall(context) ||
                      AppCustomResponsive.isMobileLarge(context) ||
                      AppCustomResponsive.isMobileMedium(context) ||
                      AppCustomResponsive.isMobileSmall(context))
                    Builder(builder: (context) {
                      return AppFutureBuilder(
                        fetchData: () => _fetchMeasureUpDataFuture,
                        successBuilder: () {
                          final measureUpUser =
                              measureUpProvider.leaderboardXps;

                          final userId = measureUpProvider.getUserId();
                          final userPictureUrl =
                              measureUpProvider.getUserPictureUrl();
                          final userName = measureUpProvider.getUserName();

                          final int isLoggedUserIndex = measureUpUser
                              .indexWhere((user) => user.userid == userId);
                          if (isLoggedUserIndex != -1) {
                            final loggedUserDetails =
                                measureUpUser[isLoggedUserIndex];
                            final totalXp = loggedUserDetails.xp +
                                loggedUserDetails.balanceValue;
                            final double progress = double.parse(
                                loggedUserDetails.progress.toStringAsFixed(1));
                            return Column(
                              children: [
                                MeasureUpUser(
                                  profilePicUrl: userPictureUrl ??
                                      AppImages.defaultFemaleUser,
                                  userLevel: loggedUserDetails.lvl,
                                  userFullName: userName!,
                                  firstXpValue: loggedUserDetails.xp,
                                  secondXpValue: totalXp,
                                  percentage: progress,
                                ),
                                const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(top: 18.0),
                                      child: Vs(),
                                    ),
                                    MeasureUpOpponent(),
                                  ],
                                ),
                              ],
                            );
                          } else {
                            // Add 10xp for login
                            return Column(
                              // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              // crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                MeasureUpUser(
                                  profilePicUrl: userPictureUrl ??
                                      AppImages.defaultFemaleUser,
                                  userLevel: '1',
                                  userFullName: userName!,
                                  firstXpValue: 10,
                                  secondXpValue: 126,
                                  percentage: 8,
                                ),
                                const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(top: 18.0),
                                      child: Vs(),
                                    ),
                                    MeasureUpOpponent(),
                                  ],
                                ),
                              ],
                            );
                          }
                        },
                        errorBuilder: (error) => Text('Error: $error'),
                      );
                    }),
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
                  title: AppString.selectColleague,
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
                controller: widget._scrollController,
                child: CustomScrollView(
                    controller: widget._scrollController,
                    slivers: [
                      MultiSliver(children: <Widget>[
                        Builder(builder: (context) {
                          return AppFutureBuilder(
                            fetchData: () => _fetchMeasureUpDataFuture,
                            successBuilder: () {
                              return SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  if (index >= itemCount) {
                                    return null;
                                  }
                                  final userData = filteredUserList[index];
                                  int itemNumber = index + 1;
                                  final token = measureUpProvider.getToken();

                                  return InkWell(
                                    onTap: () {
                                      // Pass the selected user data to the callback
                                      widget.onUserListItemClick(userData);
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 15.0),
                                          child: SizedBox(
                                            width: 30.0,
                                            height: 20.0,
                                            child: FittedBox(
                                              child: Text(
                                                '$itemNumber',
                                                style:
                                                    AppText.title_14_7.copyWith(
                                                  color: AppColors.spaceCadet,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        RoundedUserContainer(
                                          roundedUserContainerWidth:
                                              roundedUserContainerWidth,
                                          fullName: userData['fullName'] ??
                                              'Full name',
                                          showArrow: false,
                                          xpContainerLeftPosition:
                                              selectOpponXpContainerLeftPosition,
                                          roundedUserContainerBottomPadding:
                                              9.0,
                                          xpValue: userData['xp'] ?? 0,
                                          userImageURL:
                                              AppImageUrlModifier.modifyUrl(
                                                  userData['imageURL'], token!),
                                          applyHoverEffect: true,
                                        )
                                      ],
                                    ),
                                  );
                                },
                                childCount: itemCount,
                              ));
                            },
                            errorBuilder: (error) => Text('Error: $error'),
                          );
                        }),
                      ])
                    ]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
