class GradebookModel {
  final int id;
  final String? shortname;
  final String fullname;
  final String? displayname;
  final int? enrolledusercount;
  final String? idnumber;
  final dynamic visible;
  final String? summary;
  final int? summaryformat;
  final String? format;
  final bool? showgrades;
  final String? lang;
  final bool? enablecompletion;
  final bool? completionhascriteria;
  final bool? completionusertracked;
  final int? category;
  final dynamic progress;
  final bool? completed;
  final int? startdate;
  final int? enddate;
  final int? deadline;
  final int? marker;
  final int? lastaccess;
  final bool? isfavourite;
  final bool? hidden;
  final List<Activity>? activities;
  final List<Overviewfile> overviewfiles;
  final bool? showactivitydates;
  final bool? showcompletionconditions;
  final int? timemodified;
  final int lessons;
  final int completedLessons;
  final String hasCertificate;

  GradebookModel({
    required this.id,
    this.shortname,
    required this.fullname,
    this.displayname,
    this.enrolledusercount,
    this.idnumber,
    this.visible,
    this.summary,
    this.summaryformat,
    this.format,
    this.showgrades,
    this.lang,
    this.enablecompletion,
    this.completionhascriteria,
    this.completionusertracked,
    this.category,
    required this.progress,
    this.completed,
    this.startdate,
    this.enddate,
    this.deadline,
    this.marker,
    this.lastaccess,
    this.isfavourite,
    this.hidden,
    this.activities,
    required this.overviewfiles,
    this.showactivitydates,
    this.showcompletionconditions,
    this.timemodified,
    required this.lessons,
    required this.completedLessons,
    required this.hasCertificate,
  });

  factory GradebookModel.fromJson(Map<String, dynamic> json) {
    List<Activity>? activities = [];
    if (json['activities'] != null) {
      activities = List<Activity>.from(
          json['activities'].map((activity) => Activity.fromJson(activity)));
    }
    List<Overviewfile> overviewfiles = [];
    if (json['overviewfiles'] != null) {
      overviewfiles = List<Overviewfile>.from(json['overviewfiles']
          .map((overviewfile) => Overviewfile.fromJson(overviewfile)));
    }

    return GradebookModel(
      id: json['id'] ?? 0,
      shortname: json['shortname'],
      fullname: json['fullname'] ?? "",
      displayname: json['displayname'],
      enrolledusercount: json['enrolledusercount'],
      idnumber: json['idnumber'],
      visible: json['visible'],
      summary: json['summary'],
      summaryformat: json['summaryformat'],
      format: json['format'],
      showgrades: _parseBool(json['showgrades']),
      lang: json['lang'],
      enablecompletion: _parseBool(json['enablecompletion']),
      completionhascriteria: _parseBool(json['completionhascriteria']),
      completionusertracked: _parseBool(json['completionusertracked']),
      category: json['category'],
      progress: _parseType(json["progress"]),
      completed: _parseBool(json['completed']),
      startdate: json['startdate'],
      enddate: json['enddate'],
      deadline: json['deadline'],
      marker: json['marker'],
      lastaccess: json['lastaccess'],
      isfavourite: _parseBool(json['isfavourite']),
      hidden: _parseBool(json['hidden']),
      activities: activities,
      overviewfiles: overviewfiles,
      showactivitydates: _parseBool(json['showactivitydates']),
      showcompletionconditions: _parseBool(json['showcompletionconditions']),
      timemodified: json['timemodified'],
      lessons: json['lessons'] ?? 0,
      completedLessons: json['completed_lessons'] ?? 0,
      hasCertificate: json['has_certificate'] ?? '',
    );
  }

  static bool _parseBool(dynamic value) {
    if (value is bool) {
      return value;
    } else if (value is int) {
      return value == 1; // Assuming 1 represents true and 0 represents false
    } else {
      return false; // Return false for any other type
    }
  }
}

class Activity {
  final String? name;
  final int? duedate;
  final int? courseid;
  final int? userid;
  final String? status;
  final String? grade;

  Activity({
    this.name,
    this.duedate,
    this.courseid,
    this.userid,
    this.status,
    this.grade,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      name: json['name'] ?? " ",
      duedate: json['duedate'] ?? 0,
      courseid: json['courseid'] ?? 0,
      userid: json['userid'] ?? 0,
      status: json['status'] ?? "",
      grade: json['grade'] ?? "0.0",
    );
  }
}

class Overviewfile {
  String filename;
  String filepath;
  int filesize;
  String fileurl;
  int timemodified;
  String mimetype;

  Overviewfile({
    required this.filename,
    required this.filepath,
    required this.filesize,
    required this.fileurl,
    required this.timemodified,
    required this.mimetype,
  });

  factory Overviewfile.fromJson(Map<String, dynamic> json) {
    return Overviewfile(
      filename: json['filename'],
      filepath: json['filepath'],
      filesize: json['filesize'],
      fileurl: json['fileurl'],
      timemodified: json['timemodified'],
      mimetype: json['mimetype'],
    );
  }
}

dynamic _parseType(dynamic value) {
  if (value is int) {
    return value.toDouble();
  } else if (value is double) {
    return value;
  } else if (value is String) {
    return double.tryParse(value);
  } else {
    return null;
  }
}
