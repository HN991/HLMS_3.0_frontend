import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImageUrlModifier, EnrolModel, EnrolService, SessionProvider;

enum EnrolApi { coreEnrolGetUsersCourses }

class EnrolProvider extends ChangeNotifier {
  final EnrolService enrolService;

  EnrolProvider(this.enrolService);

  List<EnrolModel> enrols = []; // List to hold enrolls

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchEnrolData({
    EnrolApi api = EnrolApi.coreEnrolGetUsersCourses,
  }) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case EnrolApi.coreEnrolGetUsersCourses:
            parameters = {
              'userid': userId,
            };
            break;
        }

        enrols = await enrolService.fetchEnrols(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        for (var enrol in enrols) {
          for (var overviewfiles in enrol.overviewfiles) {
            overviewfiles.fileurl =
                AppImageUrlModifier.modifyUrl(overviewfiles.fileurl, token);
          }
        }
      } catch (error) {
        // Handle error
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }

  String _getWSFunction(EnrolApi api) {
    switch (api) {
      case EnrolApi.coreEnrolGetUsersCourses:
        return 'core_enrol_get_users_courses';
    }
  }
}
