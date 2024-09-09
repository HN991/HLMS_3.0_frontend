class QuizModel {
  final int? id;
  final int? coursemodule;
  final int? course;
  final String? name;
  final String? intro;
  final int? introformat;
  // final List<dynamic> introfiles;
  final int? section;
  final bool? visible;
  final int? groupmode;
  final int? groupingid;
  final String? lang;
  final int? timeopen;
  final int? timeclose;
  final int? timelimit;
  final String? overduehandling;
  final int? graceperiod;
  final String? preferredbehaviour;
  final int? canredoquestions;
  final int? attempts;
  final int? attemptonlast;
  final int? grademethod;
  final int? decimalpoints;
  final int? questiondecimalpoints;
  final int? reviewattempt;
  final int? reviewcorrectness;
  final int? reviewmarks;
  final int? reviewspecificfeedback;
  final int? reviewgeneralfeedback;
  final int? reviewrightanswer;
  final int? reviewoverallfeedback;
  final int? questionsperpage;
  final String? navmethod;
  final dynamic sumgrades;
  dynamic grade;
  final String? browsersecurity;
  final int? delay1;
  final int? delay2;
  final int? showuserpicture;
  final int? showblocks;
  final int? completionattemptsexhausted;
  final int? completionpass;
  final int? allowofflineattempts;
  final int? autosaveperiod;
  final int? hasfeedback;
  final int? hasquestions;
  final bool? hasgrade;
  final double? gradetopass;
  final int? quiz;
  final int? userid;
  final dynamic attempt;
  final int? uniqueid;
  final String? layout;
  final int? currentpage;
  final int? preview;
  final String? state;
  final int? timestart;
  final int? timefinish;
  final int? timemodified;
  final int? timemodifiedoffline;
  final dynamic timecheckstate;
  final int? gradednotificationsenttime;
  final int? endtime;
  final bool? isfinished;
  final bool? ispreflightcheckrequired;
  final int? slot;
  final String? type;
  final int? page;
  final String? html;
  final int? sequencecheck;
  final int? lastactiontime;
  final bool? hasautosavedstep;
  final bool? flagged;
  final int? number;
  final dynamic status;
  final bool? blockedbyprevious;
  final dynamic maxmark;
  final String? settings;
  final String? errorcode;
  final String? message;
  final List<Question>? questions;
  final List<String>? preventnewattemptreasons;

  QuizModel({
    this.id,
    this.coursemodule,
    this.course,
    this.name,
    this.intro,
    this.introformat,
    // this.introfiles,
    this.section,
    this.visible,
    this.groupmode,
    this.groupingid,
    this.lang,
    this.timeopen,
    this.timeclose,
    this.timelimit,
    this.overduehandling,
    this.graceperiod,
    this.preferredbehaviour,
    this.canredoquestions,
    this.attempts,
    this.attemptonlast,
    this.grademethod,
    this.decimalpoints,
    this.questiondecimalpoints,
    this.reviewattempt,
    this.reviewcorrectness,
    this.reviewmarks,
    this.reviewspecificfeedback,
    this.reviewgeneralfeedback,
    this.reviewrightanswer,
    this.reviewoverallfeedback,
    this.questionsperpage,
    this.navmethod,
    this.sumgrades,
    this.grade,
    this.browsersecurity,
    this.delay1,
    this.delay2,
    this.showuserpicture,
    this.showblocks,
    this.completionattemptsexhausted,
    this.completionpass,
    this.allowofflineattempts,
    this.autosaveperiod,
    this.hasfeedback,
    this.hasquestions,
    this.hasgrade,
    this.gradetopass,
    this.quiz,
    this.userid,
    this.attempt,
    this.uniqueid,
    this.layout,
    this.currentpage,
    this.preview,
    this.state,
    this.timestart,
    this.timefinish,
    this.timemodified,
    this.timemodifiedoffline,
    this.timecheckstate,
    this.gradednotificationsenttime,
    this.endtime,
    this.isfinished,
    this.ispreflightcheckrequired,
    this.slot,
    this.type,
    this.page,
    this.html,
    this.sequencecheck,
    this.lastactiontime,
    this.hasautosavedstep,
    this.flagged,
    this.number,
    this.status,
    this.blockedbyprevious,
    this.maxmark,
    this.settings,
    this.errorcode,
    this.message,
    this.questions,
    this.preventnewattemptreasons,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    List<Question>? questions = [];
    if (json['questions'] != null) {
      questions = List<Question>.from(
          json['questions'].map((question) => Question.fromJson(question)));
    }

    return QuizModel(
      id: json['id'] ?? 0,
      coursemodule: json["coursemodule"],
      course: json["course"],
      name: json["name"],
      intro: json["intro"],
      introformat: json["introformat"],
      section: json["section"],
      visible: json["visible"],
      groupmode: json["groupmode"],
      groupingid: json["groupingid"],
      lang: json["lang"],
      timeopen: json["timeopen"],
      timeclose: json["timeclose"],
      timelimit: json["timelimit"],
      overduehandling: json["overduehandling"],
      graceperiod: json["graceperiod"],
      preferredbehaviour: json["preferredbehaviour"],
      canredoquestions: json["canredoquestions"],
      attempts: json["attempts"],
      attemptonlast: json["attemptonlast"],
      grademethod: json["grademethod"],
      decimalpoints: json["decimalpoints"],
      questiondecimalpoints: json["questiondecimalpoints"],
      reviewattempt: json["reviewattempt"],
      reviewcorrectness: json["reviewcorrectness"],
      reviewmarks: json["reviewmarks"],
      reviewspecificfeedback: json["reviewspecificfeedback"],
      reviewgeneralfeedback: json["reviewgeneralfeedback"],
      reviewrightanswer: json["reviewrightanswer"],
      reviewoverallfeedback: json["reviewoverallfeedback"],
      questionsperpage: json["questionsperpage"],
      navmethod: json["navmethod"],
      sumgrades: _parseType(json["sumgrades"]),
      grade: _parseType(json["grade"]),
      browsersecurity: json["browsersecurity"],
      delay1: json["delay1"],
      delay2: json["delay2"],
      showuserpicture: json["showuserpicture"],
      showblocks: json["showblocks"],
      completionattemptsexhausted: json["completionattemptsexhausted"],
      completionpass: json["completionpass"],
      allowofflineattempts: json["allowofflineattempts"],
      autosaveperiod: json["autosaveperiod"],
      hasfeedback: json["hasfeedback"],
      hasquestions: json["hasquestions"],
      hasgrade: json["hasgrade"],
      gradetopass: _parseType(json["gradetopass"]),
      quiz: json["quiz"],
      userid: json["userid"],
      attempt: json["attempt"],
      uniqueid: json["uniqueid"],
      layout: json["layout"],
      currentpage: json["currentpage"],
      preview: json["preview"],
      state: json["state"],
      timestart: json["timestart"],
      timefinish: json["timefinish"],
      timemodified: json["timemodified"],
      timemodifiedoffline: json["timemodifiedoffline"],
      timecheckstate: json["timecheckstate"],
      gradednotificationsenttime: json["gradednotificationsenttime"],
      endtime: json["endtime"],
      isfinished: json["isfinished"],
      ispreflightcheckrequired: json["ispreflightcheckrequired"],
      slot: json["slot"],
      type: json["type"],
      page: json["page"],
      html: json["html"],
      sequencecheck: json["sequencecheck"],
      lastactiontime: json["lastactiontime"],
      hasautosavedstep: json["hasautosavedstep"],
      flagged: json["flagged"],
      number: json["number"],
      status: _parseStatus(json["status"]),
      blockedbyprevious: json["blockedbyprevious"],
      maxmark: _parseType(json["maxmark"]),
      settings: json["settings"],
      errorcode: json["errorcode"],
      message: json["message"],
      questions: questions,
      preventnewattemptreasons: json["preventnewattemptreasons"] != null
          ? List<String>.from(json["preventnewattemptreasons"].map((x) => x))
          : null,
    );
  }

  static dynamic _parseStatus(dynamic value) {
    if (value is bool) {
      return value;
    } else if (value is String || value is int || value is double) {
      return value.toString();
    } else {
      return null;
    }
  }
}

class Question {
  final int slot;
  final String type;
  final int page;
  final String html;
  // final List<dynamic> responsefileareas;
  final int sequencecheck;
  final int lastactiontime;
  final bool hasautosavedstep;
  final bool flagged;
  final int number;
  final String state;
  final String status;
  final bool blockedbyprevious;
  final String mark;
  final dynamic maxmark;
  final String? settings;

  Question({
    required this.slot,
    required this.type,
    required this.page,
    required this.html,
    // required this.responsefileareas,
    required this.sequencecheck,
    required this.lastactiontime,
    required this.hasautosavedstep,
    required this.flagged,
    required this.number,
    required this.state,
    required this.status,
    required this.blockedbyprevious,
    required this.mark,
    required this.maxmark,
    this.settings,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      slot: json["slot"],
      type: json["type"],
      page: json["page"],
      html: json["html"],
      sequencecheck: json["sequencecheck"],
      lastactiontime: json["lastactiontime"],
      hasautosavedstep: json["hasautosavedstep"],
      flagged: json["flagged"],
      number: json["number"],
      state: json["state"],
      status: json["status"],
      blockedbyprevious: json["blockedbyprevious"],
      mark: json["mark"],
      maxmark: _parseType(json["maxmark"]),
      settings: json["settings"],
    );
  }
}

class Attempt {
  final int id;
  final int quiz;
  final int userid;
  final int attempt;
  final int uniqueid;
  final String layout;
  final int currentpage;
  final int preview;
  final String state;
  final int timestart;
  final int timefinish;
  final int timemodified;
  final int timemodifiedoffline;
  final dynamic timecheckstate;
  final dynamic sumgrades;
  final int gradednotificationsenttime;

  Attempt({
    required this.id,
    required this.quiz,
    required this.userid,
    required this.attempt,
    required this.uniqueid,
    required this.layout,
    required this.currentpage,
    required this.preview,
    required this.state,
    required this.timestart,
    required this.timefinish,
    required this.timemodified,
    required this.timemodifiedoffline,
    required this.timecheckstate,
    required this.sumgrades,
    required this.gradednotificationsenttime,
  });

  factory Attempt.fromJson(Map<String, dynamic> json) {
    return Attempt(
      id: json["id"],
      quiz: json["quiz"],
      userid: json["userid"],
      attempt: json["attempt"],
      uniqueid: json["uniqueid"],
      layout: json["layout"],
      currentpage: json["currentpage"],
      preview: json["preview"],
      state: json["state"],
      timestart: json["timestart"],
      timefinish: json["timefinish"],
      timemodified: json["timemodified"],
      timemodifiedoffline: json["timemodifiedoffline"],
      timecheckstate: json["timecheckstate"],
      sumgrades: _parseType(json["sumgrades"]),
      gradednotificationsenttime: json["gradednotificationsenttime"],
    );
  }
}

dynamic _parseType(dynamic value) {
  if (value is int) {
    return value.toDouble();
  } else if (value is double) {
    return value;
  } else if (value is String) {
    return double.tryParse(value);
  } else {
    return null;
  }
}
