class CourseModel {
  final int id;
  final String? name;
  final String? description;
  final int? descriptionformat;
  final int? parent;
  final int? sortorder;
  final int? coursecount;
  final int? depth;
  final String? path;
  final String? fullname;
  final String? shortname;
  final String? idnumber;
  final String? summary;
  final int? summaryformat;
  final int? startdate;
  final int? enddate;
  final dynamic visible;
  final bool? showactivitydates;
  final bool? showcompletionconditions;
  final String? fullnamedisplay;
  final String? viewurl;
  String? courseimage;
  final int? progress;
  final bool? hasprogress;
  final bool? isfavourite;
  final bool? hidden;
  final int? timeaccess;
  final bool? showshortname;
  final String? coursecategory;
  final String? displayname;
  final int? categoryid;
  final String? categoryname;
  // final List<dynamic>? summaryfiles;
  // final List<dynamic>? contacts;
  // final List<String>? enrollmentmethods;
  final String? format;
  final int? showgrades;
  // final int? newsitems;
  // final int? maxbytes;
  // final int? showreports;
  // final int? groupmode;
  // final int? groupmodeforce;
  // final int? defaultgroupingid;
  // final int? enablecompletion;
  // final int? completionnotify;
  // final String? lang;
  // final String? theme;
  // final int? marker;
  // final List<Filter>? filters;
  // final List<Courseformatoption>? courseformatoptions;
  final List<Overviewfile>? overviewfiles;
  List<CourseModel>? children; // Add children property for categories

  CourseModel({
    required this.id,
    this.name,
    this.description,
    this.descriptionformat,
    this.parent,
    this.sortorder,
    this.coursecount,
    this.depth,
    this.path,
    this.fullname,
    this.shortname,
    this.idnumber,
    this.summary,
    this.summaryformat,
    this.startdate,
    this.enddate,
    this.visible,
    this.showactivitydates,
    this.showcompletionconditions,
    this.fullnamedisplay,
    this.viewurl,
    this.courseimage,
    this.progress,
    this.hasprogress,
    this.isfavourite,
    this.hidden,
    this.timeaccess,
    this.showshortname,
    this.coursecategory,
    this.displayname,
    this.categoryid,
    this.categoryname,
    this.format,
    this.showgrades,
    this.overviewfiles,
    this.children,
  });

  bool get isVisible {
    return visible is bool ? visible : visible == 1;
  }

  CourseModel.fromJson(
    Map<String, dynamic> json,
  )   : id = json['id'] as int,
        name = json["name"],
        description = json["description"],
        descriptionformat = json["descriptionformat"],
        parent = json["parent"],
        sortorder = json["sortorder"],
        coursecount = json["coursecount"],
        depth = json["depth"],
        path = json["path"],
        fullname = json["fullname"],
        shortname = json["shortname"],
        idnumber = json["idnumber"],
        summary = json["summary"],
        summaryformat = json["summaryformat"],
        startdate = json["startdate"],
        enddate = json["enddate"],
        visible = json["visible"],
        showactivitydates = json["showactivitydates"],
        showcompletionconditions = json["showcompletionconditions"],
        fullnamedisplay = json["fullnamedisplay"],
        viewurl = json["viewurl"],
        courseimage = json["courseimage"],
        progress = json["progress"] as int? ?? 0,
        hasprogress = json["hasprogress"],
        isfavourite = json["isfavourite"],
        hidden = json["hidden"],
        timeaccess = json["timeaccess"],
        showshortname = json["showshortname"],
        coursecategory = json["coursecategory"],
        displayname = json["displayname"],
        categoryid = json["categoryid"],
        categoryname = json["categoryname"],
        format = json["format"],
        showgrades = json["showgrades"],
        overviewfiles = (json['overviewfiles'] as List<dynamic>?)
            ?.map((overviewfiles) => Overviewfile(
                  filename: overviewfiles["filename"],
                  filepath: overviewfiles["filepath"],
                  filesize: overviewfiles["filesize"],
                  fileurl: overviewfiles["fileurl"],
                  timemodified: overviewfiles["timemodified"],
                  mimetype: overviewfiles["mimetype"],
                ))
            .toList(),
        children = [];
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
