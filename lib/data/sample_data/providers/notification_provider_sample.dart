import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show NotificationData;

class NotificationProviderSample extends ChangeNotifier {
  List<NotificationData> notificationList = [
    NotificationData(
        notificationTitle: "Database Internals Assessment",
        notificationBody:
            "Hi all! We would like to notify you that next Thursday, ",
        isNew: true),
    NotificationData(
        notificationTitle: "Database Internals Assessment",
        notificationBody:
            "Hi all! We would like to notify you that next Thursday, ",
        isNew: true),
    NotificationData(
        notificationTitle: "Database Internals Assessment",
        notificationBody:
            "Hi all! We would like to notify you that next Thursday, ",
        isNew: false),
    NotificationData(
        notificationTitle: "Database Internals Assessment",
        notificationBody:
            "Hi all! We would like to notify you that next Thursday, ",
        isNew: false),
    NotificationData(
        notificationTitle: "Database Internals Assessment",
        notificationBody:
            "Hi all! We would like to notify you that next Thursday, ",
        isNew: false),
    NotificationData(
        notificationTitle: "Database Internals Assessment",
        notificationBody:
            "Hi all! We would like to notify you that next Thursday, ",
        isNew: false),
    // Add more notification if needed
  ];
}
