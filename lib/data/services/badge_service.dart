import 'package:hslms/common/config/app_packages.dart' show BadgeModel;

abstract class BadgeService {
  Future<List<BadgeModel>> fetchBadge({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
