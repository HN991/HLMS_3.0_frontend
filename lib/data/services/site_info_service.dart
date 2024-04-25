abstract class SiteInfoService {
  Future<dynamic> getSiteInfo(
    String token,
    String wsFunction,
    Map<String, dynamic>? parameters,
  );
}
