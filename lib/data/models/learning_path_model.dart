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
      companyId: json["companyId"],
      description: json["description"] ?? '',
      enrolMethod: json["enrolMethod"],
      duration: json["duration"],
      img: json["img"] ?? '',
      status: json["status"],
      stepDetails: stepDetails,
    );
  }
}

class StepDetails {
  final String stepName;
  final String description;
  final int stepsOrder;
  final int duration;
  final int completionMethods;
  final String completionData;
  final List<dynamic>? userProgress;

  StepDetails({
    required this.stepName,
    required this.description,
    required this.stepsOrder,
    required this.duration,
    required this.completionMethods,
    required this.completionData,
    this.userProgress,
  });

  factory StepDetails.fromJson(Map<String, dynamic> json) {
    List<UserProgress> userProgress = [];
    if (json['userProgress'] != null) {
      userProgress = List<UserProgress>.from(json['userProgress']
          .map((userProgres) => UserProgress.fromJson(userProgres)));
    }
    return StepDetails(
      stepName: json['stepName'] ?? '',
      description: json['description'] ?? '',
      stepsOrder: json['stepsOrder'],
      duration: json['duration'],
      completionMethods: json['completionMethods'],
      completionData: json['completionData'] ?? '',
      userProgress: userProgress,
    );
  }
}

class UserProgress {
  final String progress;
  final int status;
  final String completedtime;

  UserProgress({
    required this.progress,
    required this.status,
    required this.completedtime,
  });

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      progress: json['progress'] ?? '',
      status: json['status'],
      completedtime: json['completedtime'] ?? '',
    );
  }
}
