import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AchievementPage,
        AppColors,
        AppResponsive,
        GlobalRatingPage,
        MeasureUpComparisonPage,
        MeasureUpMainPage,
        TopEmployeePage,
        LeaderboardProvider;

class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  final ScrollController _scrollController = ScrollController();
  Map<String, dynamic>? selectedUserData;
  bool showMeasureUpMainPage = true;
  List<Map<String, dynamic>> measureUpUserList = [];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    final measureUpProvider =
        Provider.of<LeaderboardProvider>(context, listen: false);
    await measureUpProvider.fetchLeaderboardData();

    final measureUpUsers = measureUpProvider.leaderboardXps;
    final userId = measureUpProvider.getUserId();
    measureUpUserList = measureUpUsers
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
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.backgroundGrey,
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Row(
                children: [
                  // 1st column
                  Expanded(
                    flex: 11,
                    child: Padding(
                      padding: !AppResponsive.isMobile(context)
                          ? const EdgeInsets.fromLTRB(30.0, 30.0, 10.0, 30.0)
                          : const EdgeInsets.fromLTRB(6.0, 15.0, 20.0, 15.0),
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.black.withOpacity(0.04),
                              spreadRadius: 0,
                              blurRadius: 3,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Top employee section
                            const TopEmployeePage(),

                            // Global rating section
                            const GlobalRatingPage(),

                            if (!AppResponsive.isDesktop(context))
                              Column(
                                children: [
                                  // Measure up section
                                  showMeasureUpMainPage
                                      ? MeasureUpMainPage(
                                          onUserListItemClick: (userData) {
                                            setState(() {
                                              showMeasureUpMainPage = false;
                                              selectedUserData = userData;
                                            });
                                          },
                                          scrollController: _scrollController,
                                          measureUpUserList: measureUpUserList,
                                        )
                                      : MeasureUpComparisonPage(
                                          onCompareAgainClick: () {
                                            setState(() {
                                              showMeasureUpMainPage = true;
                                            });
                                          },
                                          selectedUserData: selectedUserData,
                                        ),
                                  const AchievementPage(),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  if (AppResponsive.isDesktop(context))
                    // 2nd column
                    Expanded(
                      flex: 7,
                      child: Padding(
                        padding:
                            const EdgeInsets.fromLTRB(10.0, 30.0, 30.0, 30.0),
                        child: Column(
                          children: [
                            // Measure up section
                            showMeasureUpMainPage
                                ? MeasureUpMainPage(
                                    onUserListItemClick: (userData) {
                                      setState(() {
                                        showMeasureUpMainPage = false;
                                        selectedUserData = userData;
                                      });
                                    },
                                    scrollController: _scrollController,
                                    measureUpUserList: measureUpUserList,
                                  )
                                : MeasureUpComparisonPage(
                                    onCompareAgainClick: () {
                                      setState(() {
                                        showMeasureUpMainPage = true;
                                      });
                                    },
                                    selectedUserData: selectedUserData,
                                  ),

                            // Achievements section
                            const Padding(
                              padding: EdgeInsets.only(
                                top: 8.0,
                              ),
                              child: AchievementPage(),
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
      ),
    );
  }
}
