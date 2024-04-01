class AppImageUrlModifier {
  static String modifyUrl(String originalUrl, String token) {
    if (_isFromPlugin(originalUrl)) {
      return _modifyUrl(originalUrl, token);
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

    if (filePath.startsWith('/webservice')) {
      // URL already contains '/webservice', just append token
      String modifiedUrl = '$baseUrl$filePath?token=$token';
      return modifiedUrl;
    } else {
      // URL doesn't contain '/webservice', append it along with token
      String modifiedUrl = '$baseUrl/webservice$filePath?token=$token';
      return modifiedUrl;
    }
  }
}
