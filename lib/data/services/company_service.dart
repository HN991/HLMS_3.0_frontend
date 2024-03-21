import '../../common/config/app_packages.dart' show CompanyModel;

abstract class CompanyService {
  Future<List<CompanyModel>> fetchCompany({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
