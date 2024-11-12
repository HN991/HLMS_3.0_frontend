class GetstreamModel {
  final List<Activity>? activities;
  final int? activityCount;
  final int? actorCount;
  final DateTime? createdAt;
  final String? group;
  final String? id;
  final DateTime? updatedAt;
  final String? verb;

  GetstreamModel({
    this.activities,
    this.activityCount,
    this.actorCount,
    this.createdAt,
    this.group,
    this.id,
    this.updatedAt,
    this.verb,
  });

  factory GetstreamModel.fromJson(Map<String, dynamic> json) {
    List<Activity>? activities = [];

    if (json['activities'] != null) {
      activities = List<Activity>.from(
          json['activities'].map((activity) => Activity.fromJson(activity)));
    }

    return GetstreamModel(
      activities: activities,
      activityCount: json["activity_count"],
      actorCount: json["actor_count"],
      createdAt: json["created_at"] != null
          ? DateTime.parse(json["created_at"])
          : null,
      group: json["group"],
      id: json["id"],
      updatedAt: json["updated_at"] != null
          ? DateTime.parse(json["updated_at"])
          : null,
      verb: json["verb"],
    );
  }
}

class Activity {
  final By by;
  final String actor;
  final String foreignId;
  final String id;
  final String? link;
  final String? mimetype;
  final String object;
  final dynamic origin;
  final String target;
  final DateTime time;
  final String title;
  final String type;
  final String verb;

  Activity({
    required this.by,
    required this.actor,
    required this.foreignId,
    required this.id,
    required this.link,
    required this.mimetype,
    required this.object,
    required this.origin,
    required this.target,
    required this.time,
    required this.title,
    required this.type,
    required this.verb,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      by: By.fromJson(json["_by"]),
      actor: json["actor"],
      foreignId: json["foreign_id"],
      id: json["id"],
      link: json["link"],
      mimetype: json["mimetype"],
      object: json["object"],
      origin: json["origin"],
      target: json["target"],
      time: DateTime.parse(json["time"]),
      title: json["title"],
      type: json["type"],
      verb: json["verb"],
    );
  }
}

class By {
  final String id;
  final String name;

  By({
    required this.id,
    required this.name,
  });

  factory By.fromJson(Map<String, dynamic> json) {
    return By(
      id: json["id"],
      name: json["name"],
    );
  }
}
