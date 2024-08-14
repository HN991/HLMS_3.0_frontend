class CompletionModel {
  final int cmid;
  final int? userid;
  final int state;
  final int timecompleted;
  final int? overrideby;
  final int tracking;
  final String? modname;
  final int? instance;
  final bool? valueused;
  final bool? hascompletion;
  final bool? isautomatic;
  final bool? istrackeduser;
  final bool? uservisible;
  final List<Detail>? details;

  CompletionModel({
    required this.cmid,
    this.userid,
    required this.state,
    required this.timecompleted,
    this.overrideby,
    required this.tracking,
    this.modname,
    this.instance,
    this.valueused,
    this.hascompletion,
    this.isautomatic,
    this.istrackeduser,
    this.uservisible,
    this.details,
  });

  factory CompletionModel.fromJson(Map<String, dynamic> json) {
    List<Detail>? details = [];
    if (json['details'] != null) {
      details = List<Detail>.from(
          json['details'].map((detail) => Detail.fromJson(detail)));
    }

    return CompletionModel(
      cmid: json["cmid"],
      userid: json["userid"],
      state: json["state"],
      timecompleted: json["timecompleted"],
      overrideby: json["overrideby"],
      tracking: json["tracking"],
      modname: json["modname"],
      instance: json["instance"],
      valueused: json["valueused"],
      hascompletion: json["hascompletion"],
      isautomatic: json["isautomatic"],
      istrackeduser: json["istrackeduser"],
      uservisible: json["uservisible"],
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
