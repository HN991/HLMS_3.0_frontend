import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show QuizModel, QuizService, SessionProvider;

enum QuizMainApi {
  modQuizGetQuizzesByCourses,
  modQuizStartAttempt,
  modQuizGetAttemptAccessInformation,
  modQuizGetAttemptSummary,
  modQuizSaveAttempt,
  modQuizProcessAttempt
}

class QuizMainProvider extends ChangeNotifier {
  final QuizService quizService;

  QuizMainProvider(this.quizService);

  List<QuizModel> quizzes = []; // List to hold quizzes
  List<QuizModel> quizStart = []; // List to hold quiz start data
  List<QuizModel> quizAccessInfo = []; // List to hold quiz access info
  List<QuizModel> attemptSummary = []; // List to hold quiz attempt summary data
  List<QuizModel> saveAttempt = []; // List to hold quiz attempt save data
  List<QuizModel> processAttempt = []; // List to hold quiz process data
  List<QuizModel> saveEssay = []; // List to hold essay save data

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchQuizData({
    QuizMainApi api = QuizMainApi.modQuizGetQuizzesByCourses,
    int? courseId,
    int? quizId,
    int? attemptId,
    int? finishAttempt,
    int? timeUp,
    bool forceFetch = false,
    List<Map<String, String>>? data,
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
          case QuizMainApi.modQuizSaveAttempt:
            parameters = {
              'attemptid': attemptId.toString(),
            };
            if (data != null) {
              for (int i = 0; i < data.length; i++) {
                parameters['data[$i][name]'] = data[i]['name']!;
                parameters['data[$i][value]'] = data[i]['value']!;
              }
            }
            break;
          case QuizMainApi.modQuizProcessAttempt:
            parameters = {
              'attemptid': attemptId.toString(),
              'finishattempt': finishAttempt.toString(),
            };
            if (timeUp != null) {
              parameters['timeup'] = timeUp.toString();
            }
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
          case QuizMainApi.modQuizSaveAttempt:
            saveAttempt = fetchedData;
            break;
          case QuizMainApi.modQuizProcessAttempt:
            processAttempt = fetchedData;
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
      case QuizMainApi.modQuizSaveAttempt:
        return 'mod_quiz_save_attempt';
      case QuizMainApi.modQuizProcessAttempt:
        return 'mod_quiz_process_attempt';
    }
  }

  Future<dynamic> saveEssayData(int? attemptId, List<Map<String, String>>? data,
      {bool forceFetch = false}) async {
    if (!_isDataLoaded || forceFetch) {
      _isDataLoaded = false;
      try {
        final token = await SessionProvider.getToken();

        final params = <String, dynamic>{};
        params['wstoken'] = token;
        params['moodlewsrestformat'] = 'json';
        params['wsfunction'] = 'mod_quiz_save_attempt';
        params['attemptid'] = attemptId.toString();
        if (data != null) {
          for (int i = 0; i < data.length; i++) {
            params['data[$i][name]'] = data[i]['name']!;
            params['data[$i][value]'] = data[i]['value']!;
          }
        }

        saveEssay = await quizService.saveEssay(params);
      } catch (error) {
        // print('Error fetching quiz data in provider: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }
}
