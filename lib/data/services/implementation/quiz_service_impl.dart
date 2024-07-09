import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, QuizModel, QuizService;

class QuizServiceImpl implements QuizService {
  @override
  Future<List<QuizModel>> fetchQuizzes({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      final uri = AppApi.getUrl(
        token: token,
        wsFunction: wsFunction,
        parameters: parameters,
      );
      final url = Uri.parse(uri);
      final response = await http.get(url);
      if (response.statusCode == 200) {
        // print("data fetch successful from api: $wsFunction");
        final data = jsonDecode(response.body);
        // print("data content: $data");

        // Handle logic based on API response structure
        if (data is List<dynamic>) {
          // print("1st");
          return parseQuizList(data);
        } else if (data.containsKey('grade') &&
            data.containsKey('attempt') &&
            data.containsKey('questions')) {
          // print("8th");
          return parseQuizListReview(data);
        } else if (data.containsKey('quizzes')) {
          final quizzesJson = data['quizzes'] as List<dynamic>;
          // print("2nd");
          return parseQuizList(quizzesJson);
        } else if (data.containsKey('attempts')) {
          final quizzesJson = data['attempts'] as List<dynamic>;
          // print("5th");
          return parseQuizList(quizzesJson);
        } else if (data.containsKey('questions')) {
          final quizzesJson = data['questions'] as List<dynamic>;
          // print("7th");
          return parseQuizList(quizzesJson);
        } else if (data.containsKey('attempt')) {
          final quizJson = data['attempt'] as Map<String, dynamic>;
          // print("6th");
          return [QuizModel.fromJson(quizJson)];
        }
        if (data is Map<String, dynamic>) {
          // print("4th");
          return [QuizModel.fromJson(data)];
        } else {
          // print("3rd");
          throw ErrorModel.fromJSon(data);
        }
      } else {
        throw Exception("Failed to get data: ${response.statusCode}");
      }
    } catch (e) {
      // print("An error occurred in service: $e");
      rethrow;
    }
  }

  List<QuizModel> parseQuizList(List<dynamic>? quizzesJson) {
    if (quizzesJson?.isNotEmpty == true) {
      return quizzesJson!
          .map<QuizModel>((quiz) => QuizModel.fromJson(quiz))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }

  List<QuizModel> parseQuizListReview(Map<String, dynamic> data) {
    final grade = data['grade'];
    final attemptJson = data['attempt'] as Map<String, dynamic>;
    final questionsJson = data['questions'] as List<dynamic>;

    List<QuizModel> quizzes = [];

    // QuizModel object from attempt data and set the grade
    final attemptModel = QuizModel.fromJson(attemptJson)..grade = grade;
    quizzes.add(attemptModel);
    // Add the parsed questions
    quizzes.addAll(parseQuizList(questionsJson));

    // print("Grade extracted: $grade");
    // print("attempt extracted: $attemptJson");
    return quizzes;
  }
}
