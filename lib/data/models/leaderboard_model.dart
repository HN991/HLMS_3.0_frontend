class LeaderboardModel {
  final int id;
  final String userpic;
  final String userid;
  final String name;
  final int xp;
  final String courseid;
  final String lvl;
  final String levelName;
  final int balanceValue;
  final double progress;

  LeaderboardModel({
    required this.id,
    required this.userpic,
    required this.userid,
    required this.name,
    required this.xp,
    required this.courseid,
    required this.lvl,
    required this.levelName,
    required this.balanceValue,
    required this.progress,
  });

  factory LeaderboardModel.fromJson(Map<String, dynamic> json) {
    return LeaderboardModel(
      id: json['id'] ?? 0,
      userpic: json["userpic"],
      userid: json["userid"],
      name: json["name"],
      xp: json["xp"],
      courseid: json["courseid"],
      lvl: json["lvl"],
      levelName: json["levelName"],
      balanceValue: json["balanceValue"],
      progress: json["progress"]?.toDouble(),
    );
  }
}
