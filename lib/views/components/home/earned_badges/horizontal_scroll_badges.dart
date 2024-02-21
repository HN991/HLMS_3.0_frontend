import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show EarnedBadgeProvider, EarnedBadgeWidget;
import 'package:provider/provider.dart';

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
                return EarnedBadgeWidget(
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
