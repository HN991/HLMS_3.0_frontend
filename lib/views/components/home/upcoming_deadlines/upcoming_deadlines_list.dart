import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImages, AppString, AppText, SvgPicture, UpcomingDeadlineTile;

class UpcomingDeadlineList extends StatelessWidget {
  const UpcomingDeadlineList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 29, left: 20, right: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(AppString.upcomingEvents, style: AppText.title_24_7),
              SvgPicture.asset(AppImages.calendar)
            ],
          ),
        ),
        const SizedBox(
          height: 5,
        ),
        const UpcomingDeadlineTile()
      ],
    );
  }
}
