import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppProviders,
        BadgeApi,
        BadgeProvider,
        EarnedBadgeWidget,
        AppImages;

class HorizontalScrollBadges extends StatelessWidget {
  const HorizontalScrollBadges({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 200,
        child: Builder(
          builder: (context) {
            final badgeProvider = Provider.of<BadgeProvider>(context);
            // print(courseProvider.courses);
            return AppFutureBuilder(
              fetchData: () async {
                await badgeProvider.fetchBadgeData(
                  api: BadgeApi.coreBadgesGetUserBadges,
                );
              },
              successBuilder: () {
                if (badgeProvider.badges.isNotEmpty) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: badgeProvider.badges.length,
                    itemBuilder: (context, index) {
                      final badge = badgeProvider.badges[index];

                      return EarnedBadgeWidget(
                        badgeImage: badge.badgeurl!,
                        title: badge.name,
                        subtitle: '',
                      );
                    },
                  );
                } else {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return const EarnedBadgeWidget(
                        badgeImage: AppImages.defaultBadge,
                        title: 'No badge',
                        subtitle: 'No badge available',
                      );
                    },
                  );
                }
              },
              errorBuilder: (error) => Text('Error: $error'),
            );
          },
        ),
      ),
    );
  }
}
