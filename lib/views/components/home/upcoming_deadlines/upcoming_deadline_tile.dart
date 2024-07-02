import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppDateTimeFormats,
        AppFutureBuilder,
        AppImages,
        AppProviders,
        AppString,
        AppText,
        CountdownTimer,
        GradebookProvider;

import 'package:provider/provider.dart';

class UpcomingDeadlineTile extends StatelessWidget {
  const UpcomingDeadlineTile({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
                  return ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: gradebookProvider.gradebooks.length,
                    itemBuilder: (context, index) {
                      final gradebook = gradebookProvider.gradebooks[index];
                      final activities =
                          gradebook.activities?.where((activity) {
                                if (activity.duedate == null) return false;
                                final dueDate =
                                    DateTime.fromMillisecondsSinceEpoch(
                                        activity.duedate! * 1000);
                                final now = DateTime.now();
                                return dueDate.isAfter(now) &&
                                    dueDate.isBefore(
                                        now.add(const Duration(days: 7)));
                              }).toList() ??
                              [];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // if (activities.isEmpty)
                          //   const Text('No activities due in the next 7 days'),
                          for (var i = 0; i < activities.length; i++)
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ListTile(
                                    leading: Image.asset(AppImages.rocket),
                                    trailing:
                                        const Icon(Icons.arrow_forward_ios),
                                    title: Text(
                                        activities[i].name ?? AppString.noName),
                                    subtitle: Text(
                                      activities[i].duedate != null
                                          ? AppDateTimeFormats
                                              .formatTimestampToReadableDate(
                                                  activities[i].duedate!)
                                          : AppString.noDueDate,
                                    ),
                                  ),
                                  if (activities[i].duedate != null)
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const SizedBox(
                                          height: 20,
                                          width: 20,
                                        ),
                                        const Text(AppString.timeRemaining),
                                        const SizedBox(width: 30),
                                        SizedBox(
                                          width: 250,
                                          child: CountdownTimer(
                                            duration: DateTime
                                                    .fromMillisecondsSinceEpoch(
                                                        activities[i].duedate! *
                                                            1000)
                                                .difference(DateTime.now()),
                                            warningTime: 24,
                                            timerFontStyle: AppText.title_20_9,
                                            timerHorizontalPadding: 15,
                                            timerVerticalPadding: 5,
                                            warningImageURL: AppImages.fire,
                                            warningImageSize: 24,
                                          ),
                                        ),
                                      ],
                                    ),
                                  const SizedBox(height: 20),
                                  if (i < activities.length - 1)
                                    const Divider(),
                                ],
                              ),
                            ),
                        ],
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
