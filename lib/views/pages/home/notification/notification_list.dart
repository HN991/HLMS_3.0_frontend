import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show NotificationProvider, NotificationTile;

class NotificationList extends StatelessWidget {
  const NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    var notificationProvider = Provider.of<NotificationProvider>(context);

    return ListView.builder(
      itemCount: notificationProvider.notificationList.length,
      itemBuilder: (context, index) {
        var notification = notificationProvider.notificationList[index];

        return NotificationTile(
          notificationTitle: notification.notificationTitle,
          notificationBody: notification.notificationBody,
          isNewStatus: notification.isNew!,
        );
      },
    );
  }
}
