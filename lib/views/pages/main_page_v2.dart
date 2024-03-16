import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppImages,
        AppProviders,
        AppResponsive,
        AppString,
        AppText,
        Coins,
        ContentViewPage,
        CoreUserGetCourseUserProfilesProvider,
        CoreUserGetUsersProvider,
        CoursesPage,
        EventsPage,
        HomePage,
        LeaderboardPage,
        Notifications,
        PathwaysPage,
        RewardCenter,
        SocialWallPage,
        SvgPicture,
        ToolBar,
        UserProfile;

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<Widget> _screens = [
    const HomePage(),
    const SocialWallPage(),
    const CoursesPage(),
    const PathwaysPage(),
    const EventsPage(),
    const LeaderboardPage(),
    // const GradebookPage(),
    const ContentViewPage(),
  ];
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: Scaffold(
        appBar: ToolBar(
          logoUrl: AppImages.appLogo,
          actions: [
            //This screen width part should removed once the UI design is completed
            Text(
              ' (Screen Width: ${MediaQuery.of(context).size.width})',
              style: const TextStyle(fontSize: 10),
            ),
            if (!AppResponsive.isMobile(context))
              const Row(
                children: [
                  Coins(coins: '253'),
                  SizedBox(width: 24),
                  RewardCenter(),
                  SizedBox(width: 24),
                  Notifications(notificationsCount: '1'),
                  SizedBox(width: 24),
                ],
              ),
            Builder(
              builder: (context) {
                final courseUserProvider =
                    Provider.of<CoreUserGetCourseUserProfilesProvider>(context);
                final coreUserProvider =
                    Provider.of<CoreUserGetUsersProvider>(context);
                return AppFutureBuilder(
                  fetchData: () async {
                    await courseUserProvider.fetchUserData(
                        '22'); // Manually passed the course id for testing
                    await coreUserProvider.fetchUserData('');
                  },
                  successBuilder: () {
                    return UserProfile(
                      username: courseUserProvider.fullName.isNotEmpty
                          ? courseUserProvider.fullName
                          : '',
                      userEmail: coreUserProvider.email.isNotEmpty
                          ? coreUserProvider.email
                          : '',
                    );
                  },
                  errorBuilder: (error) => Text('Error: $error'),
                  loadingIndicatorHeight: 42.0,
                );
              },
            ),
          ],
        ),
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.only(left: 15),
              child: !AppResponsive.isMobile(context) ? _sideMenu() : null,
            ),
            Expanded(child: _screens[_selectedIndex]),
          ],
        ),
      ),
    );
  }

  Drawer _sideMenu() {
    return Drawer(
      backgroundColor: AppColors.antiflashWhite,
      elevation: 0,
      width: 112,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            _listTile(
              0,
              AppImages.home,
              AppString.home,
            ),
            _listTile(
              1,
              AppImages.socialWall,
              AppString.socialWall,
            ),
            _listTile(
              2,
              AppImages.courses,
              AppString.courses,
            ),
            _listTile(
              3,
              AppImages.pathways,
              AppString.pathways,
            ),
            _listTile(
              4,
              AppImages.events,
              AppString.events,
            ),
            _listTile(
              5,
              AppImages.leaderboard,
              AppString.leaderboard,
            ),
            _listTile(
              6,
              AppImages.gradebook,
              AppString.gradebook,
            ),
          ],
        ),
      ),
    );
  }

  Widget _listTile(int tileIndex, String iconUrl, String tileTitle) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,
      onTap: () {
        _onItemTaped(tileIndex);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 1000),
          width: 92,
          height: 74,
          color: _selectedIndex == tileIndex ? AppColors.backgroundGrey : null,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                iconUrl,
                width: 30,
                height: 30,
                // ignore: deprecated_member_use
                color: _selectedIndex == tileIndex ? AppColors.blue : null,
              ),
              Text(
                tileTitle,
                style: _selectedIndex == tileIndex
                    ? AppText.title_12_7.copyWith(
                        color: AppColors.blue,
                      )
                    : AppText.title_12_4.copyWith(
                        color: AppColors.unselectedGrey,
                      ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _onItemTaped(int selectedIndex) {
    setState(() {
      _selectedIndex = selectedIndex;
    });
  }
}
