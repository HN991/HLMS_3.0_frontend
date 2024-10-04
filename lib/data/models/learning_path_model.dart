class LearningPathModel {
  final int id;
  final String name;
  final int companyId;
  final String description;
  final int enrolMethod;
  final dynamic duration;
  final String img;
  final int status;
  final List<dynamic>? stepDetails;

  LearningPathModel({
    required this.id,
    required this.name,
    required this.companyId,
    required this.description,
    required this.enrolMethod,
    required this.duration,
    required this.img,
    required this.status,
    this.stepDetails,
  });

  factory LearningPathModel.fromJson(Map<String, dynamic> json) {
    List<StepDetails>? stepDetails = [];
    if (json['stepDetails'] != null) {
      stepDetails = List<StepDetails>.from(json['stepDetails']
          .map((stepDetail) => StepDetails.fromJson(stepDetail)));
    }

    return LearningPathModel(
      id: json["id"],
      name: json["name"] ?? '',
      companyId: json["companyId"] ?? 0,
      description: json["description"] ?? '',
      enrolMethod: json["enrolMethod"] ?? 0,
      duration: json["duration"] ?? 0,
      img: json["img"] ?? '',
      status: json["status"] ?? 0,
      stepDetails: stepDetails,
    );
  }
}

class StepDetails {
  final String stepId;
  final String stepName;
  final String description;
  final int stepsOrder;
  final int duration;
  final int completionMethods;
  final String completionData;
  final List<dynamic>? courseDetails;

  StepDetails({
    required this.stepId,
    required this.stepName,
    required this.description,
    required this.stepsOrder,
    required this.duration,
    required this.completionMethods,
    required this.completionData,
    this.courseDetails,
  });

  factory StepDetails.fromJson(Map<String, dynamic> json) {
    List<CourseDetail> courseDetails = [];
    if (json['courseDetails'] != null) {
      courseDetails = List<CourseDetail>.from(json['courseDetails']
          .map((courseDetail) => CourseDetail.fromJson(courseDetail)));
    }
    return StepDetails(
      stepId: json['stepId'] ?? '',
      stepName: json['stepName'] ?? '',
      description: json['description'] ?? '',
      stepsOrder: json['stepsOrder'] ?? 0,
      duration: json['duration'] ?? 0,
      completionMethods: json['completionMethods'] ?? 0,
      completionData: json['completionData'] ?? '',
      courseDetails: courseDetails,
    );
  }
}

class CourseDetail {
  String courseId;
  String courseName;
  String sequence;
  dynamic timeenrolled;
  dynamic timestarted;
  dynamic timecompleted;
  int enrolled;
  int started;
  int completed;

  CourseDetail({
    required this.courseId,
    required this.courseName,
    required this.sequence,
    required this.timeenrolled,
    required this.timestarted,
    required this.timecompleted,
    required this.enrolled,
    required this.started,
    required this.completed,
  });

  factory CourseDetail.fromJson(Map<String, dynamic> json) {
    return CourseDetail(
      courseId: json["courseId"] ?? '',
      courseName: json["courseName"] ?? '',
      sequence: json["sequence"] ?? '',
      timeenrolled: json["timeenrolled"],
      timestarted: json["timestarted"],
      timecompleted: json["timecompleted"],
      enrolled: json["enrolled"] ?? 0,
      started: json["started"] ?? 0,
      completed: json["completed"] ?? 0,
    );
  }
}
