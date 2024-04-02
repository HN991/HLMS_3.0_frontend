class AppImageUrlModifier {
  static String modifyUrl(String originalUrl, String token) {
    if (_isFromPlugin(originalUrl)) {
      final modifiedUrl = _modifyUrl(originalUrl, token);
      return modifiedUrl;
    } else {
      return originalUrl;
    }
  }

  static bool _isFromPlugin(String url) {
    return url.contains('/pluginfile.php/');
  }

  static String _modifyUrl(String url, String token) {
    Uri uri = Uri.parse(url);

    String baseUrl = uri.origin;
    String filePath = uri.path;

    String modifiedUrl;

    if (filePath.contains('/webservice/')) {
      modifiedUrl = '$baseUrl$filePath?token=$token';
    } else {
      modifiedUrl = '$baseUrl/webservice$filePath?token=$token';
    }

    return modifiedUrl;
  }
}
