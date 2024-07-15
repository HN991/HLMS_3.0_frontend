class UserProgressModel {
  final int userid;
  final int year;
  final List<MonthlyCompletion> monthlyCompletion;

  UserProgressModel({
    required this.userid,
    required this.year,
    required this.monthlyCompletion,
  });

  factory UserProgressModel.fromJson(Map<String, dynamic> json) {
    List<MonthlyCompletion>? monthlyCompletions = [];
    if (json['monthly_completion'] != null) {
      monthlyCompletions = List<MonthlyCompletion>.from(
          json['monthly_completion'].map((monthlyCompletion) =>
              MonthlyCompletion.fromJson(monthlyCompletion)));
    }
    return UserProgressModel(
      userid: json["userid"] ?? 0,
      year: json["year"] ?? 0,
      monthlyCompletion: monthlyCompletions,
    );
  }
}

class MonthlyCompletion {
  final int month;
  final int completed;

  MonthlyCompletion({
    required this.month,
    required this.completed,
  });

  factory MonthlyCompletion.fromJson(Map<String, dynamic> json) {
    return MonthlyCompletion(
      month: json["month"] ?? 0,
      completed: json["completed"] ?? 0,
    );
  }
}
