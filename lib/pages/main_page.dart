import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hslms/components/coins.dart';
import 'package:hslms/components/notifications.dart';
import 'package:hslms/components/reward_center.dart';
import 'package:hslms/components/tool_bar.dart';
import 'package:hslms/components/user_profile.dart';
import 'package:hslms/config/app_images.dart';
import 'package:hslms/config/app_responsive.dart';
import 'package:hslms/config/app_string.dart';
import 'package:hslms/pages/courses_page.dart';
import 'package:hslms/pages/events_page.dart';
import 'package:hslms/pages/gradebook_page.dart';
import 'package:hslms/pages/home_page.dart';
import 'package:hslms/pages/leaderboard_page.dart';
import 'package:hslms/pages/pathways_page.dart';
import 'package:hslms/pages/social_wall_page.dart';
import 'package:hslms/style/app_colors.dart';
import 'package:hslms/style/app_text.dart';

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
    const GradebookPage()
  ];
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ToolBar(
        logoUrl: AppImages.appLogo,
        actions: [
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
          const UserProfile(
            username: 'Sabrina Holmes',
            userEmail: 'S.Holmes@gmail.com',
          )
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
    );
  }

  Drawer _sideMenu() {
    return Drawer(
      backgroundColor: AppColors.background,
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
                color: _selectedIndex == tileIndex
                    ? AppColors.blue
                    : AppColors.unselectedGrey,
              ),
              Text(
                tileTitle,
                style: _selectedIndex == tileIndex
                    ? AppText.title_12_1.copyWith(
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
