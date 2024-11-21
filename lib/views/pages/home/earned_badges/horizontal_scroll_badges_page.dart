import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppProviders,
        BadgeProvider,
        EarnedBadgeWidget,
        AppImages,
        AppString;

class HorizontalScrollBadgesPage extends StatelessWidget {
  const HorizontalScrollBadgesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 200,
        child: Builder(
          builder: (context) {
            final badgeProvider = Provider.of<BadgeProvider>(context);
            final ScrollController scrollController = ScrollController();

            return AppFutureBuilder(
              fetchData: () async {
                await badgeProvider.fetchBadgeData();
              },
              successBuilder: () {
                final activeBadges = badgeProvider.badges
                    .where((badge) => badge.status != 4)
                    .toList();

                return GestureDetector(
                  onHorizontalDragUpdate: (details) {
                    scrollController.jumpTo(
                      scrollController.offset - details.delta.dx,
                    );
                  },
                  child: ListView.builder(
                    controller: scrollController,
                    scrollDirection: Axis.horizontal,
                    itemCount:
                        activeBadges.isNotEmpty ? activeBadges.length : 5,
                    itemBuilder: (context, index) {
                      if (activeBadges.isNotEmpty) {
                        final badge = activeBadges[index];
                        return EarnedBadgeWidget(
                          badgeImage: badge.badgeurl!,
                          title: badge.name,
                          subtitle: badge.description,
                        );
                      } else {
                        return const EarnedBadgeWidget(
                          badgeImage: AppImages.defaultBadge,
                          title: AppString.noBadge,
                          subtitle: AppString.noBadgeAvailable,
                        );
                      }
                    },
                  ),
                );
              },
              errorBuilder: (error) => Text('Error: $error'),
            );
          },
        ),
      ),
    );
  }
}
