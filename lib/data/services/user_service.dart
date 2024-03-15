import '../../common/config/app_packages.dart' show UserModel;

abstract class UserService {
  Future<List<UserModel>> fetchUser(String endpoint,String userId , String token);
}
