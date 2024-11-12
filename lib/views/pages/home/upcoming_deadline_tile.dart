import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppDateTimeFormats,
        AppFutureBuilder,
        AppImages,
        AppProviders,
        AppString,
        AppText,
        CountdownTimer,
        GradebookProvider,
        HomeResponsive;

import 'package:provider/provider.dart';

class UpcomingDeadlineTile extends StatelessWidget {
  const UpcomingDeadlineTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final double timerWidth = HomeResponsive().timerWidth(context);
    final TextStyle timerFontSize = HomeResponsive().timerFontSize(context);
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 305,
        child: Builder(
          builder: (context) {
            final gradebookProvider = Provider.of<GradebookProvider>(context);
            return AppFutureBuilder(
              fetchData: () => gradebookProvider.fetchGradebookData(),
              successBuilder: () {
                if (gradebookProvider.gradebooks.isNotEmpty) {
                  // Flatten all activities from all gradebooks and filter them
                  final activities = gradebookProvider.gradebooks
                      .expand((gradebook) => gradebook.activities ?? [])
                      .where((activity) {
                    if (activity.duedate == null) return false;
                    final dueDate = DateTime.fromMillisecondsSinceEpoch(
                        activity.duedate! * 1000);
                    final now = DateTime.now();
                    return dueDate.isAfter(now) &&
                        dueDate.isBefore(now.add(const Duration(days: 7)));
                  }).toList();

                  if (activities.isEmpty) {
                    return const Center(
                        child: Text(
                      AppString.noUpcommingEvents,
                      style: AppText.title_20_9,
                    ));
                  }

                  return ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: activities.length,
                    itemBuilder: (context, index) {
                      final activity = activities[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              leading: Image.asset(AppImages.rocket),
                              trailing: const Icon(
                                Icons.arrow_forward_ios,
                                size: 12,
                              ),
                              title: Text(
                                activity.name ?? AppString.noName,
                                style: AppText.title_20_7,
                              ),
                              subtitle: Text(
                                activity.duedate != null
                                    ? AppDateTimeFormats.formatDate(
                                        activity.duedate.toString(),
                                        AppDateTimeFormats.dateEDMMMM)
                                    : AppString.noDueDate,
                              ),
                            ),
                            if (activity.duedate != null)
                              Container(
                                margin: const EdgeInsets.only(left: 60),
                                width: 350,
                                // decoration: BoxDecoration(
                                //     // border: Border.all(color: AppColors.red),
                                //     ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    const SizedBox(height: 20),
                                    const Text(AppString.timeRemaining),
                                    const SizedBox(width: 30),
                                    SizedBox(
                                      width: timerWidth,
                                      child: CountdownTimer(
                                        duration:
                                            DateTime.fromMillisecondsSinceEpoch(
                                                    activity.duedate! * 1000)
                                                .difference(DateTime.now()),
                                        warningTime: 24,
                                        timerFontStyle: timerFontSize,
                                        timerHorizontalPadding: 15,
                                        timerVerticalPadding: 5,
                                        warningImageURL: AppImages.fire,
                                        warningImageSize: 24,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            const SizedBox(height: 20),
                            if (index < activities.length - 1)
                              const Divider(
                                endIndent: 30,
                                indent: 25,
                              ),
                          ],
                        ),
                      );
                    },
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
      ),
    );
  }
}
