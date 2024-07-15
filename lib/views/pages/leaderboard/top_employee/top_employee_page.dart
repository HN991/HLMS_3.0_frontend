import 'package:flutter/widgets.dart';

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
        TitleName,
        TopRunnerUps,
        TopWinner;

class TopEmployeePage extends StatefulWidget {
  const TopEmployeePage({
    super.key,
  });

  @override
  State<TopEmployeePage> createState() => _TopEmployeePageState();
}

class _TopEmployeePageState extends State<TopEmployeePage> {
  late Future<void> _fetchLeaderboardDataFuture;

  @override
  void initState() {
    super.initState();
    _fetchLeaderboardDataFuture = _fetchData();
  }

  Future<void> _fetchData() async {
    final leaderboardProvider =
        Provider.of<LeaderboardProvider>(context, listen: false);
    await leaderboardProvider.fetchLeaderboardData();
  }

  @override
  Widget build(BuildContext context) {
    final double height =
        LeaderboardResponsive().getTopEmployeeSectionHeight(context);

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(10.0),
        topRight: Radius.circular(10.0),
      ),
      child: Container(
        color: AppColors.white,
        height: height,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28.0, 28.0, 3.0, 28.0),
          child: Align(
            alignment: Alignment.topLeft,
            child: Column(
              children: [
                Row(
                  children: [
                    TitleName(
                      title: AppString.topEmployees,
                      fontStyle: !AppResponsive.isMobile(context)
                          ? AppText.title_30_7
                          : AppText.title_26_7,
                    ),
                    SizedBox(
                      width: !AppResponsive.isMobile(context) ? 6.0 : 4.0,
                    ),
                    Image.asset(
                      AppImages.trophy,
                      width: !AppResponsive.isMobile(context) ? 34.0 : 30.0,
                      height: !AppResponsive.isMobile(context) ? 34.0 : 30.0,
                    ),
                  ],
                ),
                if (!(AppCustomResponsive.isTabletSmall(context) ||
                    AppCustomResponsive.isMobileLarge(context) ||
                    AppCustomResponsive.isMobileMedium(context) ||
                    AppCustomResponsive.isMobileSmall(context)))
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 10.0,
                    ),
                    child: Builder(
                      builder: (context) {
                        return AppFutureBuilder(
                          fetchData: () => _fetchLeaderboardDataFuture,
                          successBuilder: () {
                            final leaderboardProvider =
                                Provider.of<LeaderboardProvider>(context,
                                    listen: false);
                            final leaderboardXps =
                                leaderboardProvider.leaderboardXps;
                        
                            final token = leaderboardProvider.getToken();
                        
                            if (leaderboardXps.isNotEmpty) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  if (leaderboardXps.length > 1)
                                    topEmployeesWidget(
                                      positionLevel: '2',
                                      fullName: leaderboardXps[1].name,
                                      profilePic: AppImageUrlModifier.modifyUrl(
                                          leaderboardXps[1].userpic, token!),
                                      xp: leaderboardXps[1].xp,
                                    ),
                                  topEmployeesWidget(
                                    positionLevel: '1',
                                    fullName: leaderboardXps[0].name,
                                    profilePic: AppImageUrlModifier.modifyUrl(
                                        leaderboardXps[0].userpic, token!),
                                    xp: leaderboardXps[0].xp,
                                  ),
                                  if (leaderboardXps.length > 2)
                                    topEmployeesWidget(
                                      positionLevel: '3',
                                      fullName: leaderboardXps[2].name,
                                      profilePic: AppImageUrlModifier.modifyUrl(
                                          leaderboardXps[2].userpic, token),
                                      xp: leaderboardXps[2].xp,
                                    ),
                                ],
                              );
                            } else {
                              return const Center(
                                child: Text(AppString.noDataAvailable),
                              );
                            }
                          },
                          errorBuilder: (error) => Text('Error: $error'),
                          loadingIndicatorHeight: 200.0,
                        );
                      }
                    ),
                  ),
                if (AppCustomResponsive.isTabletSmall(context) ||
                    AppCustomResponsive.isMobileLarge(context) ||
                    AppCustomResponsive.isMobileMedium(context) ||
                    AppCustomResponsive.isMobileSmall(context))
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Builder(
                      builder: (context) {
                        return AppFutureBuilder(
                          fetchData: () => _fetchLeaderboardDataFuture,
                          successBuilder: () {
                            final leaderboardProvider =
                                Provider.of<LeaderboardProvider>(context,
                                    listen: false);
                            final leaderboardXps =
                                leaderboardProvider.leaderboardXps;
                        
                            final token = leaderboardProvider.getToken();
                        
                            if (leaderboardXps.isNotEmpty) {
                              return Column(
                                children: [
                                  topEmployeesWidget(
                                    positionLevel: '1',
                                    fullName: leaderboardXps[0].name,
                                    profilePic: AppImageUrlModifier.modifyUrl(
                                        leaderboardXps[0].userpic, token!),
                                    xp: leaderboardXps[0].xp,
                                  ),
                                  if (leaderboardXps.length > 1)
                                    topEmployeesWidget(
                                      positionLevel: '2',
                                      fullName: leaderboardXps[1].name,
                                      profilePic: AppImageUrlModifier.modifyUrl(
                                          leaderboardXps[1].userpic, token),
                                      xp: leaderboardXps[1].xp,
                                    ),
                                  if (leaderboardXps.length > 2)
                                    topEmployeesWidget(
                                      positionLevel: '3',
                                      fullName: leaderboardXps[2].name,
                                      profilePic: AppImageUrlModifier.modifyUrl(
                                          leaderboardXps[2].userpic, token),
                                      xp: leaderboardXps[2].xp,
                                    ),
                                ],
                              );
                            } else {
                              return const Center(
                                child: Text(AppString.noDataAvailable),
                              );
                            }
                          },
                          errorBuilder: (error) => Text('Error: $error'),
                          loadingIndicatorHeight: 200.0,
                        );
                      }
                    ),
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget topEmployeesWidget({
  required String positionLevel,
  required String fullName,
  required String profilePic,
  required int xp,
}) {
  switch (positionLevel) {
    case '1':
      return TopWinner(
        winnerProfileImage: profilePic,
        fullName: fullName,
        positionLevel: positionLevel,
        xpValue: xp,
      );
    case '2':
      return TopRunnerUps(
        runnerUpsProfileImage: profilePic,
        fullName: fullName,
        positionLevel: positionLevel,
        xpValue: xp,
      );
    case '3':
      return TopRunnerUps(
        runnerUpsProfileImage: profilePic,
        fullName: fullName,
        positionLevel: positionLevel,
        xpValue: xp,
      );
    default:
      return Container();
  }
}
