import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show CompletionModel, CompletionService, SessionProvider;

enum CompletionApi {
  coreCompletionOverrideActivityCompletionStatus,
  coreCompletionGetActivitiesCompletionStatus
}

class CompletionProvider extends ChangeNotifier {
  final CompletionService completionService;

  CompletionProvider(this.completionService);

  List<CompletionModel> completions = []; // List to hold all completions
  List<CompletionModel> completionStatus =
      []; // List to hold all completion status of activities

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchCompletionData({
    int? cmid,
    int? courseId,
    CompletionApi api =
        CompletionApi.coreCompletionOverrideActivityCompletionStatus,
    bool forceFetch = false,
  }) async {
    if (!_isDataLoaded || forceFetch) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case CompletionApi.coreCompletionOverrideActivityCompletionStatus:
            parameters = {
              'userid': userId,
              'cmid': cmid.toString(),
              'newstate': '1',
            };
            break;
          case CompletionApi.coreCompletionGetActivitiesCompletionStatus:
            parameters = {
              'userid': userId,
              'courseid': courseId.toString(),
            };
            break;
        }

        final fetchedCompletions = await completionService.fetchCompletions(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        switch (api) {
          case CompletionApi.coreCompletionGetActivitiesCompletionStatus:
            completionStatus = fetchedCompletions;
            break;

          default:
            completions = fetchedCompletions;
            break;
        }
      } catch (error) {
        // Handle error
      } finally {
        _isDataLoaded = true;
      }

      notifyListeners();
    }
  }

  String _getWSFunction(CompletionApi api) {
    switch (api) {
      case CompletionApi.coreCompletionOverrideActivityCompletionStatus:
        return 'core_completion_override_activity_completion_status';
      case CompletionApi.coreCompletionGetActivitiesCompletionStatus:
        return 'core_completion_get_activities_completion_status';
    }
  }
}
