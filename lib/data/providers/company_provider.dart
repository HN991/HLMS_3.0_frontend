import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show CompanyService, Course, SessionProvider;

enum CompanyApi {
  blockIomadCompanyAdminGetCompanyCourses,
}

class CompanyProvider extends ChangeNotifier {
  final CompanyService companyService;
  String? _token;

  CompanyProvider(this.companyService);

  String? getToken() {
    return _token;
  }

  List<Course> allCourses = []; // List to hold all company courses

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchCompanyData({
    CompanyApi api = CompanyApi.blockIomadCompanyAdminGetCompanyCourses,
  }) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        const token = '0461c4f8dd1f94f353a77e03fd21bbb3'; // Admin token
        final companyId = await SessionProvider.getCompanyId();

        _token = token;

        late Map<String, String> parameters;

        switch (api) {
          case CompanyApi.blockIomadCompanyAdminGetCompanyCourses:
            parameters = {
              'criteria[0][companyid]': companyId.toString(),
              'criteria[0][shared]': '0',
              'criteria[0][userid]': userId,
            };
            break;
        }

        final company = await companyService.fetchCompany(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        //index 0
        if (company.isNotEmpty) {
          allCourses = api == CompanyApi.blockIomadCompanyAdminGetCompanyCourses
              ? company[0].courses ?? []
              : [];
        }
      } catch (error) {
        // Handle error
      } finally {
        _isDataLoaded = true;
      }

      notifyListeners();
    }
  }

  String _getWSFunction(CompanyApi api) {
    switch (api) {
      case CompanyApi.blockIomadCompanyAdminGetCompanyCourses:
        return 'block_iomad_company_admin_get_company_courses';
    }
  }
}
