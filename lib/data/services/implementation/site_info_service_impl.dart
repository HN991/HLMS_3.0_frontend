import 'dart:convert';

import 'package:hslms/common/config/app_packages.dart'
    show ErrorModel, SiteInfoModel, SiteInfoService;

import 'package:http/http.dart' as http;

class SiteInfoServiceImpl implements SiteInfoService {
  final String domain = "https://hslmsnew.headstartcloud.com";

  @override
  Future<dynamic> getSiteInfo(String endpoint, String token) async {
    String param =
        'wstoken=$token&moodlewsrestformat=json&wsfunction=core_webservice_get_site_info';
    final url = Uri.parse("$domain/$endpoint$param");
    final response = await http.get(
      url,
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data.containsKey('userid')) {
        return SiteInfoModel.fromJSon(data);
      } else {
        return ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }
}
