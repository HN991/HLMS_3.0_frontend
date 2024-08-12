class NotificationData {
  String notificationTitle;
  String notificationBody;
  bool? isNew;

  NotificationData({
    required this.notificationTitle,
    required this.notificationBody,
    this.isNew = false,
  });
}
