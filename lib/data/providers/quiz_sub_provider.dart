import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show QuizModel, QuizService, SessionProvider;

enum QuizSubApi { modQuizGetUserBestGrade }

class QuizSubProvider extends ChangeNotifier {
  final QuizService quizService;

  QuizSubProvider(this.quizService);

  List<QuizModel> quiz = []; // List to hold quizzes

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchQuizData({
    QuizSubApi api = QuizSubApi.modQuizGetUserBestGrade,
    int? quizId,
  }) async {
    if (!_isDataLoaded) {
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
        }

        quiz = await quizService.fetchQuizzes(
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

  String _getWSFunction(QuizSubApi api) {
    switch (api) {
      case QuizSubApi.modQuizGetUserBestGrade:
        return 'mod_quiz_get_user_best_grade';
    }
  }
}
