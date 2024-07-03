import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show QuizModel, QuizService, SessionProvider;

enum QuizMainApi {
  modQuizGetQuizzesByCourses,
  modQuizStartAttempt,
  modQuizGetAttemptAccessInformation,
  modQuizGetAttemptSummary
}

class QuizMainProvider extends ChangeNotifier {
  final QuizService quizService;

  QuizMainProvider(this.quizService);

  List<QuizModel> quizzes = []; // List to hold quizzes
  List<QuizModel> quizStart = []; // List to hold quiz start data
  List<QuizModel> quizAccessInfo = []; // List to hold quiz access info
  List<QuizModel> attemptSummary = []; // List to hold quiz attempt summary data

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchQuizData({
    QuizMainApi api = QuizMainApi.modQuizGetQuizzesByCourses,
    int? courseId,
    int? quizId,
    int? attemptId,
    bool forceFetch = false,
  }) async {
    if (!_isDataLoaded || forceFetch) {
      _isDataLoaded = false;
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case QuizMainApi.modQuizGetQuizzesByCourses:
            parameters = {
              'courseids[0]': courseId.toString(),
            };
            break;
          case QuizMainApi.modQuizStartAttempt:
            parameters = {
              'quizid': quizId.toString(),
            };
            break;
          case QuizMainApi.modQuizGetAttemptAccessInformation:
            parameters = {
              'quizid': quizId.toString(),
              'attemptid': attemptId.toString(),
            };
            break;
          case QuizMainApi.modQuizGetAttemptSummary:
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
          case QuizMainApi.modQuizStartAttempt:
            quizStart = fetchedData;
            break;
          case QuizMainApi.modQuizGetAttemptAccessInformation:
            quizAccessInfo = fetchedData;
            break;
          case QuizMainApi.modQuizGetAttemptSummary:
            attemptSummary = fetchedData;
            break;
          default:
            quizzes = fetchedData;
            break;
        }
      } catch (error) {
        // print('Error fetching quiz data in provider: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }

  String _getWSFunction(QuizMainApi api) {
    switch (api) {
      case QuizMainApi.modQuizGetQuizzesByCourses:
        return 'mod_quiz_get_quizzes_by_courses';
      case QuizMainApi.modQuizStartAttempt:
        return 'mod_quiz_start_attempt';
      case QuizMainApi.modQuizGetAttemptAccessInformation:
        return 'mod_quiz_get_attempt_access_information';
      case QuizMainApi.modQuizGetAttemptSummary:
        return 'mod_quiz_get_attempt_summary';
    }
  }
}
