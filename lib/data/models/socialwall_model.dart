class SocialwallModel {
  final int? userid;
  final String? userpic;
  final int? likeCount;
  final List<LikeInfo>? likeInfo;

  SocialwallModel({
    this.userid,
    this.userpic,
    this.likeCount,
    this.likeInfo,
  });

  factory SocialwallModel.fromJson(Map<String, dynamic> json) {
    List<LikeInfo>? likeInfo = [];

    if (json['likeInfo'] != null) {
      likeInfo = List<LikeInfo>.from(
          json['likeInfo'].map((like) => LikeInfo.fromJson(like)));
    }

    return SocialwallModel(
      userid: json["userid"],
      userpic: json["userpic"],
      likeCount: json["likeCount"],
      likeInfo: likeInfo,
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
