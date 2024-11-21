class NotificationModel {
  final List<dynamic> notifications;
  final int unreadcount;

  NotificationModel({
    required this.unreadcount,
    required this.notifications,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    List<Notifications>? notifications = [];
    if (json['notifications'] != null) {
      notifications = List<Notifications>.from(json['notifications']
          .map((notification) => Notifications.fromJson(notification)));
    }

    return NotificationModel(
      notifications: notifications,
      unreadcount: json["unreadcount"] ?? 0,
    );
  }
}

class Notifications {
  final int id;
  // final int useridfrom;
  // final int useridto;
  final String subject;
  // final String shortenedsubject;
  final String text;
  // final String fullmessage;
  // final int fullmessageformat;
  // final String fullmessagehtml;
  // final String smallmessage;
  // final String contexturl;
  // final String contexturlname;
  // final int timecreated;
  // final String timecreatedpretty;
  // final int timeread;
  final bool read;
  // final bool deleted;
  // final String iconurl;
  // final String component;
  // final String eventtype;
  // final String customdata;

  Notifications({
    required this.id,
    // required this.useridfrom,
    // required this.useridto,
    required this.subject,
    // required this.shortenedsubject,
    required this.text,
    // required this.fullmessage,
    // required this.fullmessageformat,
    // required this.fullmessagehtml,
    // required this.smallmessage,
    // required this.contexturl,
    // required this.contexturlname,
    // required this.timecreated,
    // required this.timecreatedpretty,
    // required this.timeread,
    required this.read,
    // required this.deleted,
    // required this.iconurl,
    // required this.component,
    // required this.eventtype,
    // required this.customdata,
  });

  factory Notifications.fromJson(Map<String, dynamic> json) {
    return Notifications(
      id: json["id"] ?? 0,
      // useridfrom: json["useridfrom"] ?? 0,
      // useridto: json["useridto"] ?? 0,
      subject: json["subject"] ?? " ",
      // shortenedsubject: json["shortenedsubject"],
      text: json["text"] ?? " ",
      // fullmessage: json["fullmessage"] ?? " ",
      // fullmessageformat: json["fullmessageformat"] ?? 0,
      // fullmessagehtml: json["fullmessagehtml"] ?? " ",
      // smallmessage: json["smallmessage"] ?? " ",
      // contexturl: json["contexturl"] ?? " ",
      // contexturlname: json["contexturlname"] ?? " ",
      // timecreated: json["timecreated"] ?? 0,
      // timecreatedpretty: json["timecreatedpretty"] ?? 0,
      // timeread: json["timeread"] ?? 0,
      read: json["read"] ?? false,
      // deleted: json["deleted"],
      // iconurl: json["iconurl"] ?? " ",
      // component: json["component"] ?? " ",
      // eventtype: json["eventtype"] ?? " ",
      // customdata: json["customdata"] ?? " ",
    );
  }
}
