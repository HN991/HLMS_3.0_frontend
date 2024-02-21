import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show BadgeWidget, ChangeNotifierProvider, Consumer, EarnedBadgeProvider;

class HorizontalScrollBadges extends StatelessWidget {
  const HorizontalScrollBadges({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => EarnedBadgeProvider(),
      child: Consumer<EarnedBadgeProvider>(
        builder: (context, provider, _) {
          return SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: provider.badges.length,
              itemBuilder: (context, index) {
                return BadgeWidget(
                  badgeData: provider.badges[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
