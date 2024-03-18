class EnrolModel {
  final int id;
  final String shortname;
  final String fullname;
  final String displayname;
  final int enrolledusercount;
  final String idnumber;
  final int visible;
  final String summary;
  final int summaryformat;
  final String format;
  final bool showgrades;
  final String lang;
  final bool enablecompletion;
  final bool completionhascriteria;
  final bool completionusertracked;
  final int category;
  final int progress;
  final bool completed;
  final int startdate;
  final int enddate;
  final int marker;
  final dynamic lastaccess;
  final bool isfavourite;
  final bool hidden;
  // final List<dynamic> overviewfiles;
  final bool showactivitydates;
  final bool showcompletionconditions;
  final int timemodified;

  EnrolModel({
    required this.id,
    required this.shortname,
    required this.fullname,
    required this.displayname,
    required this.enrolledusercount,
    required this.idnumber,
    required this.visible,
    required this.summary,
    required this.summaryformat,
    required this.format,
    required this.showgrades,
    required this.lang,
    required this.enablecompletion,
    required this.completionhascriteria,
    required this.completionusertracked,
    required this.category,
    required this.progress,
    required this.completed,
    required this.startdate,
    required this.enddate,
    required this.marker,
    required this.lastaccess,
    required this.isfavourite,
    required this.hidden,
    required this.showactivitydates,
    required this.showcompletionconditions,
    required this.timemodified,
  });

  EnrolModel.fromJson(Map<String, dynamic> json)
      : id = json['id'] as int,
        shortname = json["shortname"],
        fullname = json["fullname"],
        displayname = json["displayname"],
        enrolledusercount = json["enrolledusercount"],
        idnumber = json["idnumber"],
        visible = json["visible"],
        summary = json["summary"],
        summaryformat = json["summaryformat"],
        format = json["format"],
        showgrades = json["showgrades"],
        lang = json["lang"],
        enablecompletion = json["enablecompletion"],
        completionhascriteria = json["completionhascriteria"],
        completionusertracked = json["completionusertracked"],
        category = json["category"],
        progress = json["progress"] as int? ?? 0,
        completed = json["completed"],
        startdate = json["startdate"],
        enddate = json["enddate"],
        marker = json["marker"],
        lastaccess = json["lastaccess"],
        isfavourite = json["isfavourite"],
        hidden = json["hidden"],
        showactivitydates = json["showactivitydates"],
        showcompletionconditions = json["showcompletionconditions"],
        timemodified = json["timemodified"];
}
