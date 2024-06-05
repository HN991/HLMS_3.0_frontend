import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show QuizModel, QuizService, SessionProvider;

enum QuizMainApi { modQuizGetQuizzesByCourses }

class QuizMainProvider extends ChangeNotifier {
  final QuizService quizService;

  QuizMainProvider(this.quizService);

  List<QuizModel> quizzes = []; // List to hold quizzes

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchQuizData({
    QuizMainApi api = QuizMainApi.modQuizGetQuizzesByCourses,
    int? courseId,
  }) async {
    if (!_isDataLoaded) {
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
        }

        quizzes = await quizService.fetchQuizzes(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );
      } catch (error) {
        // Handle error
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
    }
  }
}
