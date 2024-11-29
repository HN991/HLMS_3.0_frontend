import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppProviders,
        AppString,
        NotificationApi,
        NotificationProvider,
        NotificationTile;

class NotificationList extends StatelessWidget {
  const NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        child: Builder(
          builder: (context) {
            final notificationProvider =
                Provider.of<NotificationProvider>(context);
            // final ScrollController scrollController = ScrollController();
            return AppFutureBuilder(
              fetchData: () => notificationProvider.fetchNotificationData(
                api: NotificationApi.messagePopupGetPopupNotifications,
              ),
              successBuilder: () {
                if (notificationProvider.notificationsl.isNotEmpty) {
                  final List notification = notificationProvider.notificationsl
                      .expand((notify) => notify.notifications)
                      .toList();

                  return ListView.builder(
                    itemCount: notification.length,
                    itemBuilder: (context, index) {
                      final notify = notification[index];

                      return NotificationTile(
                        notificationTitle: notify.subject,
                        notificationBody: notify.text,
                        isNewStatus: notify.read,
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
