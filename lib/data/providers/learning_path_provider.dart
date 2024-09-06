import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppImageUrlModifier,
        LearningPathModel,
        LearningPathService,
        SessionProvider;

enum LearningPathApi { localLearningpathList }

class LearningPathProvider extends ChangeNotifier {
  final LearningPathService learningPathService;

  LearningPathProvider(this.learningPathService);

  List<LearningPathModel> learningPaths = []; // List to hold Learningpath

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchLearningPathData({
    LearningPathApi api = LearningPathApi.localLearningpathList,
    bool forceFetch = false,
  }) async {
    if (!_isDataLoaded || forceFetch) {
      try {
        final userId = await SessionProvider.getuserId();
        final companyId = await SessionProvider.getCompanyId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case LearningPathApi.localLearningpathList:
            parameters = {
              'userid': userId,
              'companyid': companyId.toString(),
            };
            break;
        }

        learningPaths = await learningPathService.fetchLearningPath(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        for (var learningPath in learningPaths) {
          AppImageUrlModifier.modifyUrl(learningPath.img, token);
        }
      } catch (error) {
        // print("error: $error");
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }

  String _getWSFunction(LearningPathApi api) {
    switch (api) {
      case LearningPathApi.localLearningpathList:
        return 'local_learningpath_list';
    }
  }
}
