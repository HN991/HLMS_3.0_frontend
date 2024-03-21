class CourseModel {
  final int id;
  final String name;
  final String description;
  final int descriptionformat;
  final int parent;
  final int sortorder;
  final int coursecount;
  final int depth;
  final String path;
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
        children = [];
}
