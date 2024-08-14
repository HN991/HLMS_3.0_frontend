import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show QuizModel, QuizService, SessionProvider;

enum QuizSubApi {
  modQuizGetUserBestGrade,
  modQuizGetUserAttempts,
  modQuizGetAttemptAccessInformationBasic,
  modQuizGetAttemptReview
}

class QuizSubProvider extends ChangeNotifier {
  final QuizService quizService;

  QuizSubProvider(this.quizService);

  List<QuizModel> quiz = []; // List to hold quizzes
  List<QuizModel> userAttempts = []; // List to hold user attempts
  List<QuizModel> quizAccessInfoBasic =
      []; // List to hold basic quiz access info
  List<QuizModel> reviewAttempt = []; // List to hold quiz review data

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchQuizData({
    QuizSubApi api = QuizSubApi.modQuizGetUserBestGrade,
    int? quizId,
    int? attemptId,
    String? attemptStatus,
    bool forceFetch = false,
  }) async {
    if (!_isDataLoaded || forceFetch) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case QuizSubApi.modQuizGetUserBestGrade:
            parameters = {
              'quizid': quizId.toString(),
              'userid': userId.toString(),
            };
            break;
          case QuizSubApi.modQuizGetUserAttempts:
            parameters = {
              'quizid': quizId.toString(),
              'userid': userId.toString(),
              'status': attemptStatus!,
            };
            break;
          case QuizSubApi.modQuizGetAttemptAccessInformationBasic:
            parameters = {
              'quizid': quizId.toString(),
            };
            break;
          case QuizSubApi.modQuizGetAttemptReview:
            parameters = {
              'attemptid': attemptId.toString(),
            };
            break;
        }

        final fetchedData = await quizService.fetchQuizzes(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        switch (api) {
          case QuizSubApi.modQuizGetUserAttempts:
            userAttempts = fetchedData;
            break;
          case QuizSubApi.modQuizGetAttemptAccessInformationBasic:
            quizAccessInfoBasic = fetchedData;
            break;
          case QuizSubApi.modQuizGetAttemptReview:
            reviewAttempt = fetchedData;
            break;
          default:
            quiz = fetchedData;
            break;
        }
      } catch (error) {
        // Handle error
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }

  String _getWSFunction(QuizSubApi api) {
    switch (api) {
      case QuizSubApi.modQuizGetUserBestGrade:
        return 'mod_quiz_get_user_best_grade';
      case QuizSubApi.modQuizGetUserAttempts:
        return 'mod_quiz_get_user_attempts';
      case QuizSubApi.modQuizGetAttemptAccessInformationBasic:
        return 'mod_quiz_get_attempt_access_information';
      case QuizSubApi.modQuizGetAttemptReview:
        return 'mod_quiz_get_attempt_review';
    }
  }
}
