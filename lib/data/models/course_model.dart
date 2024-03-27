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
  final bool? visible;
  final bool? showactivitydates;
  final bool? showcompletionconditions;
  final String? fullnamedisplay;
  final String? viewurl;
  final String? courseimage;
  final int? progress;
  final bool? hasprogress;
  final bool? isfavourite;
  final bool? hidden;
  final int? timeaccess;
  final bool? showshortname;
  final String? coursecategory;

  List<CourseModel>? children; // Add children property for categories

  CourseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.descriptionformat,
    required this.parent,
    required this.sortorder,
    required this.coursecount,
    required this.depth,
    required this.path,
    required this.children,
    required this.fullname,
    required this.idnumber,
    required this.summary,
    required this.startdate,
    required this.shortname,
    required this.summaryformat,
    required this.enddate,
    required this.visible,
    required this.showactivitydates,
    required this.showcompletionconditions,
    required this.fullnamedisplay,
    required this.viewurl,
    required this.courseimage,
    required this.progress,
    required this.hasprogress,
    required this.isfavourite,
    required this.hidden,
    required this.timeaccess,
    required this.showshortname,
    required this.coursecategory,
  });

  CourseModel.fromJson(Map<String, dynamic> json)
      : id = json['id'] as int,
        name = json["name"],
        description = json["description"],
        descriptionformat = json["descriptionformat"] as int? ?? 0,
        parent = json["parent"],
        sortorder = json["sortorder"],
        coursecount = json["coursecount"],
        depth = json["depth"],
        path = json["path"],
        children = [],
        fullname = json["fullname"],
        shortname = json["shortname"],
        idnumber = json["idnumber"],
        summary = json["summary"],
        summaryformat = json["summaryformat"] as int? ?? 0,
        startdate = json["startdate"] as int? ?? 0,
        enddate = json["enddate"] as int? ?? 0,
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
        timeaccess = json["timeaccess"] as int? ?? 0,
        showshortname = json["showshortname"],
        coursecategory = json["coursecategory"];
}
