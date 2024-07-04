import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImageUrlModifier, GradebookModel, GradebookService, SessionProvider;

enum GradebookApi { blockIomadCompanyAdminGetUsersGradebook }

class GradebookProvider extends ChangeNotifier {
  final GradebookService gradebookService;

  GradebookProvider(this.gradebookService);

  List<GradebookModel> gradebooks = []; // List to hold gradebookls

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchGradebookData({
    GradebookApi api = GradebookApi.blockIomadCompanyAdminGetUsersGradebook,
  }) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case GradebookApi.blockIomadCompanyAdminGetUsersGradebook:
            parameters = {
              'userid': userId,
            };
            break;
        }

        gradebooks = await gradebookService.fetchGradebooks(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        for (var gradebook in gradebooks) {
          for (var overviewfiles in gradebook.overviewfiles) {
            overviewfiles.fileurl =
                AppImageUrlModifier.modifyUrl(overviewfiles.fileurl, token);
          }
        }
      } catch (error) {
        // Handle error
        // print('Error: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }

  String _getWSFunction(GradebookApi api) {
    switch (api) {
      case GradebookApi.blockIomadCompanyAdminGetUsersGradebook:
        return 'block_iomad_company_admin_get_users_gradebook';
    }
  }
}
