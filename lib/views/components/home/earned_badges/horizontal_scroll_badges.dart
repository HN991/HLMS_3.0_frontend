import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppProviders,
        BadgeApi,
        BadgeProvider,
        EarnedBadgeWidget;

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
                  return const Center(
                    child: Text(
                        'No data available'), // Not added to the AppString because this is a sample page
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
