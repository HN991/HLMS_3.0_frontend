import '../../common/config/app_packages.dart' show CompletionModel;

abstract class CompletionService {
  Future<List<CompletionModel>> fetchCompletions({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
