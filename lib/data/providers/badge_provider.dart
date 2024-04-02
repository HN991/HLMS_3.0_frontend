import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImageUrlModifier, BadgeModel, BadgeService, SessionProvider;

enum BadgeApi { coreBadgesGetUserBadges }

class BadgeProvider extends ChangeNotifier {
  final BadgeService badgeService;

  BadgeProvider(this.badgeService);

  List<BadgeModel> badges = [];
  // late String badgeName = 'Chef'; // Initialize a default value
  // late String email = 'Email'; // Initialize a default value
  // late String firstName; // Variable to store first name
  // List<Enrolledcourse> enrolledCourses = []; // List to hold enrolled courses
  // late String badgePictureUrl = AppImages.badgeOne;

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchBadgeData({
    api = BadgeApi.coreBadgesGetUserBadges,
  }) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();
        // firstName = (await SessionProvider.getFirstname()) ?? '';
        // fullName = (await SessionProvider.getFullname()) ?? '';
        // badgePictureUrl = (await SessionProvider.getUserPictureUrl()) ?? '';

        // badgePictureUrl = AppImageUrlModifier.modifyUrl(badgePictureUrl, token);

        late Map<String, String> parameters;

        switch (api) {
          case BadgeApi.coreBadgesGetUserBadges:
            parameters = {
              'userid': userId,
            };
            break;
        }

        badges = await badgeService.fetchBadge(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        for (var badge in badges) {
          badge.badgeurl =
              AppImageUrlModifier.modifyUrl(badge.badgeurl!, token);
        }
      } catch (error) {
        // Handle error
      } finally {
        _isDataLoaded = true;
      }

      notifyListeners();
    }
  }

  String _getWSFunction(BadgeApi api) {
    switch (api) {
      case BadgeApi.coreBadgesGetUserBadges:
        return 'core_badges_get_user_badges';
    }
  }
}
