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
  final dynamic courseid;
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
  String? badgeurl;
  final List<Alignment> alignment;
  final List<Relatedbadges> relatedbadges;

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
    this.badgeurl,
    required this.alignment,
    required this.relatedbadges,
  });

  BadgeModel.fromJson(Map<String, dynamic> json)
      : id = json["id"] as int,
        name = json["name"],
        description = json["description"],
        timecreated = json["timecreated"],
        timemodified = json["timemodified"],
        usercreated = json["usercreated"],
        usermodified = json["usermodified"],
        issuername = json["issuername"],
        issuerurl = json["issuerurl"],
        issuercontact = json["issuercontact"],
        expiredate = json["expiredate"],
        expireperiod = json["expireperiod"],
        type = json["type"],
        courseid = json["courseid"],
        message = json["message"],
        messagesubject = json["messagesubject"],
        attachment = json["attachment"],
        notification = json["notification"],
        nextcron = json["nextcron"],
        status = json["status"],
        issuedid = json["issuedid"],
        uniquehash = json["uniquehash"],
        dateissued = json["dateissued"],
        dateexpire = json["dateexpire"],
        visible = json["visible"],
        email = json["email"],
        version = json["version"],
        language = json["language"],
        imageauthorname = json["imageauthorname"],
        imageauthoremail = json["imageauthoremail"],
        imageauthorurl = json["imageauthorurl"],
        imagecaption = json["imagecaption"],
        badgeurl = json["badgeurl"],
        alignment = (json['alignment'] as List<dynamic>)
            .map(
              (alignment) => Alignment(
                id: alignment['id'] as int,
                badgeid: alignment['badgeid'],
                targetName: alignment['targetName'],
                targetUrl: alignment['targetUrl'],
                targetDescription: alignment['targetDescription'],
                targetFramework: alignment['targetFramework'],
                targetCode: alignment['targetCode'],
              ),
            )
            .toList(),
        relatedbadges = (json['relatedbadges'] as List<dynamic>)
            .map((relatedbadges) => Relatedbadges(
                  id: relatedbadges['id'] as int,
                  name: relatedbadges['name'],
                  version: relatedbadges['version'],
                  language: relatedbadges['language'],
                  type: relatedbadges['type'],
                ))
            .toList();
}

class Alignment {
  final int id;
  final int badgeid;
  final String targetName;
  final String targetUrl;
  final String targetDescription;
  final String targetFramework;
  final String targetCode;

  Alignment({
    required this.id,
    required this.badgeid,
    required this.targetName,
    required this.targetUrl,
    required this.targetDescription,
    required this.targetFramework,
    required this.targetCode,
  });
}

class Relatedbadges {
  final int id;
  final String name;
  final String version;
  final String language;
  final int type;

  Relatedbadges({
    required this.id,
    required this.name,
    required this.version,
    required this.language,
    required this.type,
  });
}
