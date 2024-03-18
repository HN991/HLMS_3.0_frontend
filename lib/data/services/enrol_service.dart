import '../../common/config/app_packages.dart' show EnrolModel;

abstract class EnrolService {
  Future<List<EnrolModel>> fetchEnrols({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
