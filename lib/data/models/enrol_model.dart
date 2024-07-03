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
  final double progress;
  final bool completed;
  final int startdate;
  final int enddate;
  final int marker;
  final dynamic lastaccess;
  final bool isfavourite;
  final bool hidden;
  final List<Overviewfile> overviewfiles;
  final bool showactivitydates;
  final bool showcompletionconditions;
  final int timemodified;
  final int deadline;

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
    required this.overviewfiles,
    required this.showactivitydates,
    required this.showcompletionconditions,
    required this.timemodified,
    required this.deadline,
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
        progress = json["progress"] as double? ?? 0,
        completed = json["completed"],
        startdate = json["startdate"],
        enddate = json["enddate"],
        marker = json["marker"],
        lastaccess = json["lastaccess"],
        isfavourite = json["isfavourite"],
        hidden = json["hidden"],
        overviewfiles = (json['overviewfiles'] as List<dynamic>)
            .map((overviewfiles) => Overviewfile(
                  filename: overviewfiles["filename"],
                  filepath: overviewfiles["filepath"],
                  filesize: overviewfiles["filesize"],
                  fileurl: overviewfiles["fileurl"],
                  timemodified: overviewfiles["timemodified"],
                  mimetype: overviewfiles["mimetype"],
                ))
            .toList(),
        showactivitydates = json["showactivitydates"],
        showcompletionconditions = json["showcompletionconditions"],
        deadline = json["deadline"],
        timemodified = json["timemodified"];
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
}
