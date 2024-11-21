import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppFutureBuilder, AppProviders, AppString, NotificationTile;
import 'package:hslms/data/providers/notification_provider.dart';
import 'package:provider/provider.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 365,
        child: Builder(
          builder: (context) {
            final notificationProvider =
                Provider.of<NotificationProvider>(context);
            final ScrollController scrollController = ScrollController();
            print("len ${notificationProvider.notificationsl.length}");
            return AppFutureBuilder(
              fetchData: () => notificationProvider.fetchNotificationData(
                api: NotificationApi.messagePopupGetPopupNotifications,
              ),
              successBuilder: () {
                if (notificationProvider.notificationsl.isNotEmpty) {
                  return GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      scrollController.jumpTo(
                        scrollController.offset - details.delta.dx,
                      );
                    },
                    child: ListView.builder(
                      controller: scrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: notificationProvider.notificationsl.length,
                      itemBuilder: (context, index) {
                        final notification =
                            notificationProvider.notificationsl[index];
                        // print('adfadf${notification.notifications.first[0]}');
                        // final notificationsInfo =
                        //     // ignore: unnecessary_null_comparison
                        //     notification.notifications != null
                        //         ? List<Notification>.from(
                        //                 notification.notifications)
                        //             .toList()
                        //         : <Notification>[];

                        return const NotificationTile(
                          notificationTitle: "TEst",
                          notificationBody: "TEST b",
                          isNewStatus: true,
                        );
                      },
                    ),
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
