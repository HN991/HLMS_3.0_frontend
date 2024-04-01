class BadgeModel {
  final int id;
  final String name;
  final String description;
  final int timecreated;
  final int timemodified;
  final int usercreated;
  final int usermodified;
  final String issuername;
  final String issuerurl;
  final String issuercontact;
  final dynamic expiredate;
  final dynamic expireperiod;
  final int type;
  final int courseid;
  final String message;
  final String messagesubject;
  final int attachment;
  final int notification;
  final dynamic nextcron;
  final int status;
  final int issuedid;
  final String uniquehash;
  final int dateissued;
  final dynamic dateexpire;
  final int visible;
  final String email;
  final String version;
  final String language;
  final String imageauthorname;
  final String imageauthoremail;
  final String imageauthorurl;
  final String imagecaption;
  final String badgeurl;
  final List<dynamic> alignment;
  final List<dynamic> relatedbadges;

  BadgeModel({
    required this.id,
    required this.name,
    required this.description,
    required this.timecreated,
    required this.timemodified,
    required this.usercreated,
    required this.usermodified,
    required this.issuername,
    required this.issuerurl,
    required this.issuercontact,
    required this.expiredate,
    required this.expireperiod,
    required this.type,
    required this.courseid,
    required this.message,
    required this.messagesubject,
    required this.attachment,
    required this.notification,
    required this.nextcron,
    required this.status,
    required this.issuedid,
    required this.uniquehash,
    required this.dateissued,
    required this.dateexpire,
    required this.visible,
    required this.email,
    required this.version,
    required this.language,
    required this.imageauthorname,
    required this.imageauthoremail,
    required this.imageauthorurl,
    required this.imagecaption,
    required this.badgeurl,
    required this.alignment,
    required this.relatedbadges,
  });

  factory BadgeModel.fromJson(Map<String, dynamic> json) => BadgeModel(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        timecreated: json["timecreated"],
        timemodified: json["timemodified"],
        usercreated: json["usercreated"],
        usermodified: json["usermodified"],
        issuername: json["issuername"],
        issuerurl: json["issuerurl"],
        issuercontact: json["issuercontact"],
        expiredate: json["expiredate"],
        expireperiod: json["expireperiod"],
        type: json["type"],
        courseid: json["courseid"],
        message: json["message"],
        messagesubject: json["messagesubject"],
        attachment: json["attachment"],
        notification: json["notification"],
        nextcron: json["nextcron"],
        status: json["status"],
        issuedid: json["issuedid"],
        uniquehash: json["uniquehash"],
        dateissued: json["dateissued"],
        dateexpire: json["dateexpire"],
        visible: json["visible"],
        email: json["email"],
        version: json["version"],
        language: json["language"],
        imageauthorname: json["imageauthorname"],
        imageauthoremail: json["imageauthoremail"],
        imageauthorurl: json["imageauthorurl"],
        imagecaption: json["imagecaption"],
        badgeurl: json["badgeurl"],
        alignment: List<dynamic>.from(json["alignment"].map((x) => x)),
        relatedbadges: List<dynamic>.from(json["relatedbadges"].map((x) => x)),
      );
}
