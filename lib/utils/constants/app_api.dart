class AppApi {
  static const String domain = 'https://hslmsnew.headstartcloud.com';
  static const String restEndpoint = 'webservice/rest/server.php?';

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
