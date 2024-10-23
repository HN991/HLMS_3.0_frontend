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
        LeaderboardProvider,
        LeaderboardResponsive,
        RoundedUserContainer,
        TitleName;

class GlobalRatingPage extends StatefulWidget {
  const GlobalRatingPage({
    super.key,
  });

  @override
  State<GlobalRatingPage> createState() => _GlobalRatingPageState();
}

class _GlobalRatingPageState extends State<GlobalRatingPage> {
  late Future<void> _fetchRatingsDataFuture;

  @override
  void initState() {
    super.initState();
    _fetchRatingsDataFuture = _fetchData();
  }

  Future<void> _fetchData() async {
    final ratingsProvider =
        Provider.of<LeaderboardProvider>(context, listen: false);
    await ratingsProvider.fetchLeaderboardData(forceFetch: true);
  }

  @override
  Widget build(BuildContext context) {
    final ratingsProvider =
        Provider.of<LeaderboardProvider>(context, listen: false);

    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);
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
              padding: !isMobileTab
                  ? const EdgeInsets.fromLTRB(28.0, 18.0, 3.0, 0.0)
                  : const EdgeInsets.fromLTRB(12.0, 18.0, 3.0, 0.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: Column(children: [
                  Row(
                    children: [
                      TitleName(
                        title: AppString.leaderboard,
                        fontStyle: !isMobileTab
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
            height: AppResponsive.isDesktop(context) ? 730.0 : 270.0,
            child: Scrollbar(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SizedBox(
                  height: AppResponsive.isDesktop(context) ? 730.0 : 270.0,
                  width: double.infinity,
                  child: Builder(builder: (context) {
                    return AppFutureBuilder(
                      fetchData: () => _fetchRatingsDataFuture,
                      successBuilder: () {
                        final userListRatings = ratingsProvider.leaderboardXps;
                        final itemCount = userListRatings.length < 20
                            ? userListRatings.length
                            : 20;
                        if (userListRatings.isNotEmpty) {
                          return ListView.builder(
                            shrinkWrap: true,
                            itemCount: itemCount,
                            itemBuilder: (context, index) {
                              final usersRatings = userListRatings[index];
                              int itemNumber = index + 1;

                              final token = ratingsProvider.getToken();

                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(bottom: 15.0),
                                    child: SizedBox(
                                      width: 30.0,
                                      height: 20.0,
                                      child: FittedBox(
                                        alignment: Alignment.centerRight,
                                        child: Text(
                                          '$itemNumber',
                                          style: !isMobileTab
                                              ? AppText.title_14_7.copyWith(
                                                  color: AppColors.spaceCadet,
                                                )
                                              : AppText.title_13_7.copyWith(
                                                  color: AppColors.spaceCadet,
                                                ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        right: !isMobileTab ? 15.0 : 14.0,
                                        left: !isMobileTab ? 0.0 : 7.0),
                                    child: RoundedUserContainer(
                                      roundedUserContainerWidth:
                                          roundedUserContainerWidth,
                                      fullName: usersRatings.name,
                                      showArrow: true,
                                      xpContainerLeftPosition:
                                          xpContainerLeftPosition,
                                      roundedUserContainerBottomPadding: 17.0,
                                      xpValue: usersRatings.xp,
                                      userImageURL:
                                          AppImageUrlModifier.modifyUrl(
                                              usersRatings.userpic, token!),
                                      specialBackgoundColor:
                                          AppColors.titanWhite,
                                      originalIndex: index,
                                      userId: usersRatings
                                          .userid, // Pass the current index as originalIndex
                                    ),
                                  )
                                ],
                              );
                            },
                          );
                        } else {
                          return const Center(
                            child: Text(AppString.noDataAvailable),
                          );
                        }
                      },
                      errorBuilder: (error) => Text('Error: $error'),
                    );
                  }),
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
            width: double.infinity,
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
                child: Builder(builder: (context) {
                  return AppFutureBuilder(
                    fetchData: () => _fetchRatingsDataFuture,
                    successBuilder: () {
                      final userRatings = ratingsProvider.leaderboardXps;

                      final userId = ratingsProvider.getUserId();
                      final userPictureUrl =
                          ratingsProvider.getUserPictureUrl();
                      final userName = ratingsProvider.getUserName();

                      final int isLoggedUserIndex = userRatings
                          .indexWhere((user) => user.userid == userId);

                      if (isLoggedUserIndex != -1) {
                        // Check if user is found
                        final loggedUserDetails =
                            userRatings[isLoggedUserIndex];
                        final loggedUserName = loggedUserDetails.name;
                        final loggedUserXp = loggedUserDetails.xp;

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 3.0),
                              child: SizedBox(
                                width: 30.0,
                                height: 20.0,
                                child: FittedBox(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    '${isLoggedUserIndex + 1}',
                                    style: !isMobileTab
                                        ? AppText.title_14_7.copyWith(
                                            color: AppColors.spaceCadet,
                                          )
                                        : AppText.title_13_7.copyWith(
                                            color: AppColors.spaceCadet,
                                          ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                  right: !isMobileTab ? 15.0 : 14.0,
                                  left: !isMobileTab ? 0.0 : 7.0),
                              child: RoundedUserContainer(
                                roundedUserContainerWidth:
                                    roundedUserContainerWidth,
                                fullName: loggedUserName,
                                showArrow: true,
                                xpContainerLeftPosition:
                                    xpContainerLeftPosition,
                                roundedUserContainerBottomPadding: 0.0,
                                xpValue: loggedUserXp,
                                userImageURL: userPictureUrl ??
                                    'https://i.postimg.cc/jqF2gXyV/default-female-user.png',
                                specialBackgoundColor: AppColors.twilightBlue,
                                originalIndex: isLoggedUserIndex,
                                userId: loggedUserDetails.userid,
                              ),
                            )
                          ],
                        );
                      } else {
                        // Add 10xp for login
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
                                    '0',
                                    style: !isMobileTab
                                        ? AppText.title_14_7.copyWith(
                                            color: AppColors.spaceCadet,
                                          )
                                        : AppText.title_13_7.copyWith(
                                            color: AppColors.spaceCadet,
                                          ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                  right: !isMobileTab ? 0.0 : 5.0),
                              child: RoundedUserContainer(
                                roundedUserContainerWidth:
                                    roundedUserContainerWidth,
                                fullName: userName!,
                                showArrow: true,
                                xpContainerLeftPosition:
                                    xpContainerLeftPosition,
                                roundedUserContainerBottomPadding: 0.0,
                                xpValue: 10,
                                userImageURL: userPictureUrl ??
                                    'https://i.postimg.cc/jqF2gXyV/default-female-user.png',
                                specialBackgoundColor: AppColors.twilightBlue,
                                originalIndex: isLoggedUserIndex,
                                userId: userId,
                              ),
                            )
                          ],
                        );
                      }
                    },
                    errorBuilder: (error) => Text('Error: $error'),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
