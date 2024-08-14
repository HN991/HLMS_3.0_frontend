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
  final List<String>? enrollmentmethods;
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
  final int? summaryFormat;
  final int? section;
  final int? hiddenByNumSections;
  final bool? userVisible;
  final int? status;
  final List<Module>? modules;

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
    this.enrollmentmethods,
    this.format,
    this.showgrades,
    this.overviewfiles,
    this.children,
    this.summaryFormat,
    this.section,
    this.hiddenByNumSections,
    this.userVisible,
    this.status,
    this.modules,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    List<Overviewfile>? overviewfiles = [];
    List<Module> modules = [];
    List<String>? enrollmentmethods = [];

    if (json['overviewfiles'] != null) {
      overviewfiles = List<Overviewfile>.from(json['overviewfiles']
          .map((overviewfile) => Overviewfile.fromJson(overviewfile)));
    }
    if (json['modules'] != null) {
      modules = List<Module>.from(
          json['modules'].map((module) => Module.fromJson(module)));
    }
    if (json['enrollmentmethods'] != null) {
      enrollmentmethods = List<String>.from(
          json['enrollmentmethods'].map((type) => type as String));
    }
    return CourseModel(
      id: json['id'] ?? 0,
      name: json['name'],
      description: json['description'],
      descriptionformat: json['descriptionformat'],
      parent: json['parent'],
      sortorder: json['sortorder'],
      coursecount: json['coursecount'],
      depth: json['depth'],
      path: json['path'],
      fullname: json['fullname'],
      shortname: json['shortname'],
      idnumber: json['idnumber'],
      summary: json['summary'],
      summaryformat: json['summaryformat'],
      startdate: json['startdate'],
      enddate: json['enddate'],
      visible: json['visible'],
      showactivitydates: _parseBool(json['showactivitydates']),
      showcompletionconditions: _parseBool(json['showcompletionconditions']),
      fullnamedisplay: json['fullnamedisplay'],
      viewurl: json['viewurl'],
      courseimage: json['courseimage'],
      progress: json['progress'] as int? ?? 0,
      hasprogress: _parseBool(json['hasprogress']),
      isfavourite: _parseBool(json['isfavourite']),
      hidden: _parseBool(json['hidden']),
      timeaccess: json['timeaccess'],
      showshortname: json['showshortname'],
      coursecategory: json['coursecategory'],
      displayname: json['displayname'],
      categoryid: json['categoryid'],
      categoryname: json['categoryname'],
      enrollmentmethods: enrollmentmethods,
      format: json['format'],
      showgrades: json['showgrades'],
      overviewfiles: overviewfiles,
      children: [],
      summaryFormat: json['summaryformat'] ?? 0,
      section: json['section'] ?? 0,
      hiddenByNumSections: json['hiddenbynumsections'] ?? 0,
      userVisible: _parseBool(json['uservisible']),
      status: json['status'] ?? 0,
      modules: modules,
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

class Overviewfile {
  final String filename;
  final String filepath;
  final int filesize;
  final String fileurl;
  final int timemodified;
  final String mimetype;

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
      filename: json['filename'] ?? '',
      filepath: json['filepath'] ?? '',
      filesize: json['filesize'] ?? 0,
      fileurl: json['fileurl'] ?? '',
      timemodified: json['timemodified'] ?? 0,
      mimetype: json['mimetype'] ?? '',
    );
  }
}

class Module {
  final int id;
  final String url;
  final String name;
  final int instance;
  final int contextId;
  final bool visible;
  final bool userVisible;
  final int visibleOnCoursePage;
  final String modIcon;
  final String modName;
  final String modPlural;
  final Map<String, dynamic>? availability;
  final int indent;
  final String? onClick;
  final dynamic afterLink;
  final String customData;
  final bool noViewLink;
  final int completion;
  final CompletionData? completionData;
  final int downloadContent;
  final List<dynamic> dates;
  String? description;
  final List<Content> contents;
  final ContentsInfo contentsInfo;

  Module({
    required this.id,
    required this.url,
    required this.name,
    required this.instance,
    required this.contextId,
    required this.visible,
    required this.userVisible,
    required this.visibleOnCoursePage,
    required this.modIcon,
    required this.modName,
    required this.modPlural,
    required this.availability,
    required this.indent,
    required this.onClick,
    required this.afterLink,
    required this.customData,
    required this.noViewLink,
    required this.completion,
    this.completionData,
    required this.downloadContent,
    required this.dates,
    this.description,
    required this.contents,
    required this.contentsInfo,
  });

  factory Module.fromJson(Map<String, dynamic> json) {
    List<Content> contents = [];
    if (json['contents'] != null) {
      contents = List<Content>.from(
          json['contents'].map((content) => Content.fromJson(content)));
    }
    return Module(
      id: json['id'] ?? 0,
      url: json['url'] ?? '',
      name: json['name'] ?? '',
      instance: json['instance'] ?? 0,
      contextId: json['contextid'] ?? 0,
      visible: _parseBool(json['visible']),
      userVisible: _parseBool(json['uservisible']),
      visibleOnCoursePage: json['visibleoncoursepage'] ?? 0,
      modIcon: json['modicon'] ?? '',
      modName: json['modname'] ?? '',
      modPlural: json['modplural'] ?? '',
      availability: json['availability'],
      indent: json['indent'] ?? 0,
      onClick: json['onclick'],
      afterLink: json['afterlink'],
      customData: json['customdata'] ?? '',
      noViewLink: _parseBool(json['noviewlink']),
      completion: json['completion'] ?? 0,
      completionData: CompletionData.fromJson(json['completiondata'] ?? {}),
      downloadContent: json['downloadcontent'] ?? 0,
      dates: json['dates'] ?? [],
      description: json["description"],
      contents: contents,
      contentsInfo: ContentsInfo.fromJson(json['contentsinfo'] ?? {}),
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

class CompletionData {
  final int state;
  final int timeCompleted;
  final dynamic overrideBy;
  final bool valueUsed;
  final bool hasCompletion;
  final bool isAutomatic;
  final bool isTrackedUser;
  final bool userVisible;
  final List<Detail> details;

  CompletionData({
    required this.state,
    required this.timeCompleted,
    required this.overrideBy,
    required this.valueUsed,
    required this.hasCompletion,
    required this.isAutomatic,
    required this.isTrackedUser,
    required this.userVisible,
    required this.details,
  });

  factory CompletionData.fromJson(Map<String, dynamic> json) {
    List<Detail>? details = [];
    if (json['details'] != null) {
      details = List<Detail>.from(
          json['details'].map((detail) => Detail.fromJson(detail)));
    }
    return CompletionData(
      state: json['state'] ?? 0,
      timeCompleted: json['timecompleted'] ?? 0,
      overrideBy: json['overrideby'],
      valueUsed: json['valueused'] ?? false,
      hasCompletion: json['hascompletion'] ?? false,
      isAutomatic: json['isautomatic'] ?? false,
      isTrackedUser: json['istrackeduser'] ?? false,
      userVisible: json['uservisible'] ?? false,
      details: details,
    );
  }
}

class Detail {
  final String rulename;
  final Rulevalue? rulevalue;

  Detail({
    required this.rulename,
    this.rulevalue,
  });

  factory Detail.fromJson(Map<String, dynamic> json) {
    return Detail(
      rulename: json["rulename"],
      rulevalue: Rulevalue.fromJson(json["rulevalue"]),
    );
  }
}

class Rulevalue {
  final int status;
  final String description;

  Rulevalue({
    required this.status,
    required this.description,
  });

  factory Rulevalue.fromJson(Map<String, dynamic> json) {
    return Rulevalue(
      status: json["status"],
      description: json["description"],
    );
  }
}

class Content {
  final String type;
  final String filename;
  final String filepath;
  final int fileSize;
  final String fileUrl;
  final int timeCreated;
  final int timeModified;
  final int sortOrder;
  final String mimeType;
  final bool isExternalFile;
  final int userId;
  final String author;
  final String license;

  Content({
    required this.type,
    required this.filename,
    required this.filepath,
    required this.fileSize,
    required this.fileUrl,
    required this.timeCreated,
    required this.timeModified,
    required this.sortOrder,
    required this.mimeType,
    required this.isExternalFile,
    required this.userId,
    required this.author,
    required this.license,
  });

  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
      type: json['type'] ?? '',
      filename: json['filename'] ?? '',
      filepath: json['filepath'] ?? '',
      fileSize: json['filesize'] ?? 0,
      fileUrl: json['fileurl'] ?? '',
      timeCreated: json['timecreated'] ?? 0,
      timeModified: json['timemodified'] ?? 0,
      sortOrder: json['sortorder'] ?? 0,
      mimeType: json['mimetype'] ?? '',
      isExternalFile: json['isexternalfile'] ?? false,
      userId: json['userid'] ?? 0,
      author: json['author'] ?? '',
      license: json['license'] ?? '',
    );
  }
}

class ContentsInfo {
  final int filesCount;
  final int filesSize;
  final int lastModified;
  final List<String> mimeTypes;
  final String repositoryType;

  ContentsInfo({
    required this.filesCount,
    required this.filesSize,
    required this.lastModified,
    required this.mimeTypes,
    required this.repositoryType,
  });

  factory ContentsInfo.fromJson(Map<String, dynamic> json) {
    List<String> mimeTypes = [];
    if (json['mimetypes'] != null) {
      mimeTypes = List<String>.from(json['mimetypes']);
    }
    return ContentsInfo(
      filesCount: json['filescount'] ?? 0,
      filesSize: json['filessize'] ?? 0,
      lastModified: json['lastmodified'] ?? 0,
      mimeTypes: mimeTypes,
      repositoryType: json['repositorytype'] ?? '',
    );
  }
}
