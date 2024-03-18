import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, EnrolModel, EnrolService;

class EnrolServiceImpl implements EnrolService {
  @override
  Future<List<EnrolModel>> fetchEnrols({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  }) async {
    final uri = AppApi.getUrl(
      token: token,
      wsFunction: wsFunction,
      parameters: parameters,
    );
    final url = Uri.parse(uri);
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Handle logic based on API response structure
      if (data is List<dynamic>) {
        return parseEnrolsList(data);
      } else {
        throw Exception('Invalid API response format');
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }

  List<EnrolModel> parseEnrolsList(List<dynamic> enrolsJson) {
    if (enrolsJson.isNotEmpty) {
      return enrolsJson
          .map<EnrolModel>((enrols) => EnrolModel.fromJson(enrols))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
