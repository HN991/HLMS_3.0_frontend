import '../../common/config/app_packages.dart' show QuizModel;

abstract class QuizService {
  Future<List<QuizModel>> fetchQuizzes({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });

  Future<dynamic> saveEssay(Map<String, dynamic> data);
}
