import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, SiteInfoModel, SiteInfoService;


class SiteInfoServiceImpl implements SiteInfoService {
  @override
  Future<dynamic> getSiteInfo(
    String token,
    String wsFunction,
    Map<String, dynamic>? parameters,
  ) async {
    final uri = AppApi.getUrl(
      token: token,
      wsFunction: wsFunction,
      parameters: parameters,
    );
    final url = Uri.parse(uri);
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
