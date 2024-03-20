import '../../common/config/app_packages.dart' show UserModel;

abstract class UserService {
  Future<List<UserModel>> fetchUser({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
