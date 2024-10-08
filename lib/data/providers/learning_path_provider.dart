import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppImageUrlModifier,
        LearningPathModel,
        LearningPathService,
        SessionProvider;

enum LearningPathApi { localLearningpath }

class LearningPathProvider extends ChangeNotifier {
  final LearningPathService learningPathService;

  LearningPathProvider(this.learningPathService);

  List<LearningPathModel> learningPaths = [];
  List<LearningPathModel> sendLearningPathEnrolled =
      []; // List to hold Learningpath

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchLearningPathData({
    LearningPathApi api = LearningPathApi.localLearningpath,
    bool forceFetch = false,
  }) async {
    if (!_isDataLoaded || forceFetch) {
      try {
        final userId = await SessionProvider.getuserId();
        final companyId = await SessionProvider.getCompanyId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case LearningPathApi.localLearningpath:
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

        // print("companyid id: ${companyid}");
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
      case LearningPathApi.localLearningpath:
        return 'local_learningpath';
    }
  }

  Future<dynamic> learningPathEnrolled(int pathId,
      {bool forceFetch = false}) async {
    if (!_isDataLoaded || forceFetch) {
      _isDataLoaded = false;
      try {
        final token = await SessionProvider.getToken();
        final userId = await SessionProvider.getuserId();

        final params = <String, dynamic>{};
        params['wstoken'] = token;
        params['moodlewsrestformat'] = 'json';
        params['wsfunction'] = 'local_learningpath_enrolled';
        params['userid'] = userId.toString();
        params['pathid'] = pathId.toString();
        sendLearningPathEnrolled =
            await learningPathService.sendLearningPathEnrolled(params);
      } catch (error) {
        // print(
        //     'Error fetching qulearning Path Enrolled data in provider: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }
}
