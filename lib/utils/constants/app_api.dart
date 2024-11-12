import 'package:hslms/common/config/app_packages.dart' show Environment;

class AppApi {
  static const String domain = Environment.domain;
  static const String restEndpoint = 'webservice/rest/server.php?';

  // GetStream
  static const getStreamUrl = Environment.getStreamUrl;
  static const apiKey = Environment.apiKey;

  static String getUrl({
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  }) {
    String url = '$domain/$restEndpoint'
        'wstoken=$token'
        '&moodlewsrestformat=json'
        '&wsfunction=$wsFunction';
    if (parameters != null) {
      parameters.forEach((key, value) {
        url += '&$key=$value';
      });
    }
    return url;
  }
}
