import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AllCoursesPage,
        AppRoutes,
        ContentViewPage,
        CoursesPage,
        GradebookPage,
        LeaderboardPage,
        LoginPage,
        MainPage,
        MilestonePage,
        PathwaysPage,
        SocialWallPage;

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey =
    GlobalKey<NavigatorState>();

GoRouter createAppRouter(bool isSessionAvailable) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: isSessionAvailable ? AppRoutes.home : AppRoutes.login,
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainPage(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SizedBox(),
            ),
          ),
          GoRoute(
            path: AppRoutes.allCourses,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AllCoursesPage(),
            ),
          ),
          GoRoute(
            path: '${AppRoutes.course}/:slugId',
            builder: (context, state) {
              final slugId = state.pathParameters['slugId']!;
              final parsed = parseSlug(slugId, state.extra as String?);

              return CoursesPage(
                  courseId: parsed.id, fullName: parsed.fullName);
            },
            routes: [
              GoRoute(
                path: 'modules',
                builder: (context, state) {
                  final slugId = state.pathParameters['slugId']!;
                  final parsed = parseSlug(slugId, state.extra as String?);

                  return ContentViewPage(
                      courseId: parsed.id, fullName: parsed.fullName);
                },
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.gradebook,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: GradebookPage(),
            ),
          ),
          GoRoute(
            path: AppRoutes.leaderboard,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: LeaderboardPage(),
            ),
          ),
          GoRoute(
            path: AppRoutes.pathways,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: PathwaysPage(),
            ),
          ),
          GoRoute(
            path: '${AppRoutes.pathway}/:slugId',
            builder: (context, state) {
              final slugId = state.pathParameters['slugId']!;
              final parsed = parseSlug(slugId, state.extra as String?);

              return MilestonePage(
                  filterId: parsed.id, fullName: parsed.fullName);
            },
          ),
          GoRoute(
            path: AppRoutes.socialWall,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SocialWallPage(),
            ),
          ),
        ],
      ),
    ],
  );
}

class ParsedSlug {
  final int id;
  final String fullName;

  ParsedSlug({required this.id, required this.fullName});
}

ParsedSlug parseSlug(String slugId, [String? extra]) {
  final parts = slugId.split('-');
  final id = int.tryParse(parts.last) ?? 0;
  final name =
      extra ?? parts.sublist(0, parts.length - 1).join(' ').toLowerCase();
  return ParsedSlug(id: id, fullName: name);
}

String generateSlug(String fullName, int courseId) {
  final slug = fullName
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9\s]'), '') 
      .replaceAll(RegExp(r'\s+'), '-');
  return '$slug-$courseId';
}