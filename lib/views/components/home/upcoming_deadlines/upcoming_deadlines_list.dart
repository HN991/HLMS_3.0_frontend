import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppImages,
        AppString,
        AppText,
        SvgPicture,
        UpcomingDeadline,
        UpcomingDeadlineProvider,
        UpcomingDeadlinesModel;

class UpcomingDeadlineList extends StatelessWidget {
  const UpcomingDeadlineList({super.key});

  @override
  Widget build(BuildContext context) {
    final upcomingDeadlineProvider =
        Provider.of<UpcomingDeadlineProvider>(context);
    List<UpcomingDeadlinesModel> upcomingDeadlines =
        upcomingDeadlineProvider.upcomingDeadlines;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(AppString.upcomingEvent, style: AppText.title_24_7),
              SvgPicture.asset(AppImages.calendar)
            ],
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        Expanded(
          child: ListView.builder(
            itemCount: upcomingDeadlines.length,
            itemBuilder: (BuildContext context, int index) {
              final deadline = upcomingDeadlines[index];
              return UpcomingDeadline(
                deadlineName: deadline.deadlineName,
                deadlineDate: deadline.deadlineDate,
                durationToEnd: deadline.durationToEnd,
                isPastDeadline: deadline.isPastDeadline,
                isLastdeadline: index == upcomingDeadlines.length - 1,
              );
            },
          ),
        ),
      ],
    );
  }
}
