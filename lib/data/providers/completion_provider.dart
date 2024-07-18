import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show CompletionModel, CompletionService, SessionProvider;

enum CompletionApi {
  coreCompletionOverrideActivityCompletionStatus,
}

class CompletionProvider extends ChangeNotifier {
  final CompletionService completionService;

  CompletionProvider(this.completionService);

  List<CompletionModel> completions = []; // List to hold all completions

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchCompletionData({
    int? cmid,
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
        }

        completions = await completionService.fetchCompletions(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );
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
    }
  }
}
