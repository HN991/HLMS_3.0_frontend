import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppImages,
        AppProviders,
        AppResponsive,
        AppRoutes,
        AppString,
        AppText,
        HomePage,
        NotificationApi,
        NotificationBar,
        NotificationProvider,
        SessionProvider,
        SvgPicture,
        ToolBar,
        UserProfile,
        UserProvider;

class MainPage extends StatefulWidget {
  final Widget child;
  const MainPage({super.key, required this.child});

  @override
  State<MainPage> createState() => _MainPageState();
}

Future<bool> _checkSessionAndNavigate() async {
  return SessionProvider.checkSessionAvailability();
}

class _MainPageState extends State<MainPage> {
  int? _courseId;
  String? _fullName;

  removeSession() async {
    SessionProvider sessionController = SessionProvider();
    sessionController.invalidateSession();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _checkSessionAndNavigate(),
        builder: (context, snapshot) {
          if (snapshot.data == false) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.go(AppRoutes.login);
            });
            return const SizedBox.shrink();
          } else {
            return MultiProvider(
              providers: AppProviders.getAppProviders(),
              child: Scaffold(
                appBar: ToolBar(
                  logoUrl: AppImages.appLogo,
                  actions: [
                    // Text(
                    //   ' (Screen Width: ${MediaQuery.of(context).size.width})',
                    //   style: const TextStyle(fontSize: 10),
                    // ),
                    if (!AppResponsive.isMobile(context))
                      Row(
                        children: [
                          //Coins(coins: '253'),
                          const SizedBox(width: 24),
                          //RewardCenter(),
                          const SizedBox(width: 24),
                          Builder(
                            builder: (context) {
                              final notificationProvider =
                                  Provider.of<NotificationProvider>(context);
                              return AppFutureBuilder(
                                fetchData: () =>
                                    notificationProvider.fetchNotificationData(
                                  api: NotificationApi
                                      .messagePopupGetPopupNotifications,
                                ),
                                successBuilder: () {
                                  if (notificationProvider
                                      .notificationsl.isNotEmpty) {
                                    final notificationUnreadCount =
                                        notificationProvider
                                            .notificationsl.first.unreadcount;
                                    List<Map<String, dynamic>> notification =
                                        notificationProvider.notificationsl
                                            .expand((notify) =>
                                                notify.notifications)
                                            .map((notify) => {
                                                  'id': notify.id,
                                                  'subject': notify.subject,
                                                  'text': notify.text,
                                                  'read': notify
                                                      .read, // Include additional fields if needed
                                                })
                                            .toList();

                                    return NotificationBar(
                                      onNotificationRead: _notificationData,
                                      notifications: notification,
                                      notificationsCount:
                                          notificationUnreadCount,
                                    );
                                  } else {
                                    return const Center(
                                      child: Text(AppString.noDataAvailable),
                                    );
                                  }
                                },
                                errorBuilder: (error) => Text('Error: $error'),
                              );
                            },
                          ),
                          // const Notifications(notificationsCount: '0'),
                          const SizedBox(width: 24),
                        ],
                      )
                    else
                      const Padding(
                        padding: EdgeInsets.only(right: 20.0),
                        // child: Notifications(notificationsCount: '0'),
                      ),
                    Builder(
                      builder: (context) {
                        final userProvider = Provider.of<UserProvider>(context);
                        return AppFutureBuilder(
                          fetchData: () => userProvider.fetchUserData(),
                          successBuilder: () {
                            return UserProfile(
                              username: userProvider.fullName,
                              userEmail: userProvider.email,
                              profilePicUrl: userProvider.userPictureUrl,
                              onRemoveSession: removeSession,
                              showUserDetails: !AppResponsive.isMobile(context)
                                  ? false
                                  : true,
                            );
                          },
                          errorBuilder: (error) => Text('Error: $error'),
                        );
                      },
                    ),
                  ],
                ),
                drawer: AppResponsive.isMobile(context) ? _sideMenu() : null,
                body: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.only(
                          left: !AppResponsive.isMobile(context) ? 0 : 0),
                      child:
                          !AppResponsive.isMobile(context) ? _sideMenu() : null,
                    ),
                    Expanded(
                      child: _wrapChildWithPage(widget.child),
                    ),
                  ],
                ),
              ),
            );
          }
        });
  }

  Drawer _sideMenu() {
    return Drawer(
      backgroundColor: AppResponsive.isMobile(context)
          ? AppColors.antiflashWhite
          : AppColors.white,
      elevation: 0,
      width: !AppResponsive.isMobile(context) ? 112 : 305,
      shape: RoundedRectangleBorder(
        borderRadius: AppResponsive.isMobile(context)
            ? const BorderRadius.only(
                topRight: Radius.circular(15),
                bottomRight: Radius.circular(15),
              )
            : BorderRadius.zero,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                  top: AppResponsive.isMobile(context) ? 25 : 0,
                  left: AppResponsive.isMobile(context) ? 24 : 0,
                  right: AppResponsive.isMobile(context) ? 24 : 0,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    if (AppResponsive.isMobile(context))
                      Padding(
                        padding: const EdgeInsets.only(left: 220.0),
                        child: SizedBox(
                          width: 35.0,
                          height: 30.0,
                          child: TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: const Icon(
                              Icons.close_rounded,
                              color: AppColors.frenchGrey,
                              size: 30.0,
                            ),
                          ),
                        ),
                      ),
                    if (AppResponsive.isMobile(context))
                      Builder(
                        builder: (context) {
                          final userProvider =
                              Provider.of<UserProvider>(context);
                          return AppFutureBuilder(
                            fetchData: () => userProvider.fetchUserData(),
                            successBuilder: () {
                              return UserProfile(
                                username: userProvider.fullName,
                                userEmail: userProvider.email,
                                profilePicUrl: userProvider.userPictureUrl,
                                showUserDetails: false,
                              );
                            },
                            errorBuilder: (error) => Text('Error: $error'),
                          );
                        },
                      ),
                    const SizedBox(height: 12),
                    _listTile(
                      0,
                      AppImages.home,
                      AppString.home,
                    ),
                    _listTile(
                      1,
                      AppImages.courses,
                      AppString.courses,
                    ),
                    _listTile(
                      2,
                      AppImages.gradebook,
                      AppString.gradebook,
                    ),
                    _listTile(
                      3,
                      AppImages.leaderboard,
                      AppString.leaderboard,
                    ),
                    _listTile(
                      4,
                      AppImages.pathways,
                      AppString.pathways,
                    ),
                    // _listTile(
                    //   5,
                    //   AppImages.events,
                    //   AppString.events,
                    // ),
                    _listTile(
                      5,
                      AppImages.socialWall,
                      AppString.socialWall,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (AppResponsive.isMobile(context))
            const Padding(
              padding: EdgeInsets.only(left: 20.0, right: 20.0),
              child: Divider(
                color: AppColors.lavanderLight,
              ),
            ),
          if (AppResponsive.isMobile(context))
            Padding(
              padding:
                  const EdgeInsets.only(bottom: 10.0, left: 24.0, right: 24.0),
              child: _listTile(
                50,
                AppImages.logout,
                AppString.logout,
              ),
            ),
        ],
      ),
    );
  }

  Widget _listTile(int tileIndex, String iconUrl, String tileTitle) {
    final isSelected = _getSelectedIndexFromRoute() == tileIndex;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,
      onTap: () {
        if (tileIndex == 50) {
          removeSession();
          context.go(AppRoutes.login);
        } else {
          _onItemTaped(tileIndex);
        }
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
            duration: const Duration(milliseconds: 1000),
            width: AppResponsive.isMobile(context) ? double.maxFinite : 92,
            height: AppResponsive.isMobile(context) ? 56 : 74,
            color: isSelected ? AppColors.backgroundGrey : null,
            child: !AppResponsive.isMobile(context)
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 12,
                      ),
                      SvgPicture.asset(
                        iconUrl,
                        width: 30,
                        height: 30,
                        // ignore: deprecated_member_use
                        color: isSelected ? AppColors.blue : null,
                      ),
                      Text(
                        tileTitle,
                        style: isSelected
                            ? AppText.title_12_7.copyWith(
                                color: AppColors.blue,
                              )
                            : AppText.title_12_4.copyWith(
                                color: AppColors.unselectedGrey,
                              ),
                      )
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        iconUrl,
                        width: 30,
                        height: 30,
                        // ignore: deprecated_member_use
                        color: isSelected ? AppColors.blue : null,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        tileTitle,
                        style: isSelected
                            ? AppText.title_16_7.copyWith(
                                color: AppColors.blue,
                              )
                            : AppText.title_16_4.copyWith(
                                color: AppColors.unselectedGrey,
                              ),
                      )
                    ],
                  )),
      ),
    );
  }

  void _onItemTaped(int selectedIndex) {
    final paths = [
      AppRoutes.home,
      AppRoutes.allCourses,
      AppRoutes.gradebook,
      AppRoutes.leaderboard,
      AppRoutes.pathways,
      AppRoutes.socialWall,
    ];
    context.go(paths[selectedIndex]);
  }

  int _getSelectedIndexFromRoute() {
    final location = GoRouterState.of(context).uri.toString();

    if (location.startsWith(AppRoutes.home)) return 0;
    if (location.startsWith(AppRoutes.allCourses) ||
        location.startsWith(AppRoutes.course)) return 1;
    if (location.startsWith(AppRoutes.gradebook)) return 2;
    if (location.startsWith(AppRoutes.leaderboard)) return 3;
    if (location.startsWith(AppRoutes.pathways) ||
        location.startsWith(AppRoutes.pathway)) return 4;
    if (location.startsWith(AppRoutes.socialWall)) return 5;

    return 0; // default to Home
  }

  Widget _wrapChildWithPage(Widget child) {
    if (GoRouterState.of(context).uri.toString() == '/main/home') {
      return HomePage(
        courseId: _courseId,
        fullName: _fullName,
      );
    }
    return child;
  }
}

Future<void> _notificationData(BuildContext context, int id) async {
  final notificationProvider =
      Provider.of<NotificationProvider>(context, listen: false);

  await notificationProvider.notificationRead(forceFetch: true, id);
}
