class CompletionModel {
  final int cmid;
  final int userid;
  final int state;
  final int timecompleted;
  final int overrideby;
  final int tracking;

  CompletionModel({
    required this.cmid,
    required this.userid,
    required this.state,
    required this.timecompleted,
    required this.overrideby,
    required this.tracking,
  });

  CompletionModel.fromJson(Map<String, dynamic> json)
      : cmid = json["cmid"],
        userid = json["userid"],
        state = json["state"],
        timecompleted = json["timecompleted"],
        overrideby = json["overrideby"],
        tracking = json["tracking"];
}
