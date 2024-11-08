class SocialwallModel {
  final int? userid;
  final String? userpic;
  final String? likeCount;
  final bool? status;
  final List<LikeInfo>? likeInfo;
  final List<CommentList>? commentList;
  final int? postid;
  final String? image;

  SocialwallModel({
    this.userid,
    this.userpic,
    this.likeCount,
    this.status,
    this.likeInfo,
    this.commentList,
    this.postid,
    this.image,
  });

  factory SocialwallModel.fromJson(Map<String, dynamic> json) {
    List<LikeInfo>? likeInfo = [];
    List<CommentList>? commentList = [];

    if (json['likeInfo'] != null) {
      likeInfo = List<LikeInfo>.from(
          json['likeInfo'].map((like) => LikeInfo.fromJson(like)));
    }

    if (json['commentList'] != null) {
      commentList = List<CommentList>.from(
          json['commentList'].map((comment) => CommentList.fromJson(comment)));
    }

    return SocialwallModel(
      userid: json["userid"],
      userpic: json["userpic"],
      likeCount:
          json["LikeCount"] != null ? _parseType(json["LikeCount"]) : null,
      status: json["status"],
      likeInfo: likeInfo,
      commentList: commentList,
      postid: json["postid"],
      image: json["image"],
    );
  }
}

class LikeInfo {
  final int id;
  final int likes;
  final String userId;
  final DateTime time;

  LikeInfo({
    required this.id,
    required this.likes,
    required this.userId,
    required this.time,
  });

  factory LikeInfo.fromJson(Map<String, dynamic> json) {
    return LikeInfo(
      id: json["id"],
      likes: json["likes"],
      userId: json["userId"],
      time: DateTime.parse(json["time"]),
    );
  }
}

class CommentList {
  final int id;
  final int postid;
  final int userId;
  final String name;
  final String comment;
  final DateTime time;

  CommentList({
    required this.id,
    required this.postid,
    required this.userId,
    required this.name,
    required this.comment,
    required this.time,
  });

  factory CommentList.fromJson(Map<String, dynamic> json) {
    return CommentList(
      id: json["id"],
      postid: json["postid"],
      userId: json["userId"],
      name: json["name"],
      comment: json["comment"],
      time: DateTime.parse(json["time"]),
    );
  }
}

String? _parseType(dynamic value) {
  if (value is int || value is double) {
    return value.toString();
  } else if (value is String) {
    return value;
  } else {
    return null;
  }
}
