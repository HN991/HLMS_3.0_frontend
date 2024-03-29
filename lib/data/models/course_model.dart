class CourseModel {
  final int id;
  final String? name;
  final String? description;
  final int? descriptionformat;
  final int? parent;
  final int sortorder;
  final int? coursecount;
  final int? depth;
  final String? path;
  final String? fullname;
  final String? displayname;
  final String? shortname;
  final int? categoryid;
  final String? categoryname;
  // final String? summary;
  // final int? summaryformat;
  // final List<dynamic>? summaryfiles;
  // final List<dynamic>? overviewfiles;
  // final bool? showactivitydates;
  // final bool? showcompletionconditions;
  // final List<dynamic>? contacts;
  // final List<String>? enrollmentmethods;
  final String? format;
  final int? showgrades;
  // final int? newsitems;
  final int? startdate;
  final int? enddate;
  // final int? maxbytes;
  // final int? showreports;
  final int? visible;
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
  List<CourseModel>? children; // Add children property for categories

  CourseModel({
    required this.id,
    this.name,
    this.description,
    this.descriptionformat,
    this.parent,
    required this.sortorder,
    this.coursecount,
    this.depth,
    this.path,
    this.fullname,
    this.displayname,
    this.shortname,
    this.categoryid,
    this.categoryname,
    this.format,
    this.showgrades,
    this.startdate,
    this.enddate,
    this.visible,
    this.children,
  });

  CourseModel.fromJson(Map<String, dynamic> json)
      : id = json['id'] as int,
        name = json["name"],
        description = json["description"],
        descriptionformat = json["descriptionformat"],
        parent = json["parent"],
        sortorder = json["sortorder"],
        coursecount = json["coursecount"],
        depth = json["depth"],
        path = json["path"],
        fullname = json["fullname"],
        displayname = json["displayname"],
        shortname = json["shortname"],
        categoryid = json["categoryid"],
        categoryname = json["categoryname"],
        format = json["format"],
        showgrades = json["showgrades"],
        startdate = json["startdate"],
        enddate = json["enddate"],
        visible = json["visible"],
        children = [];
}
