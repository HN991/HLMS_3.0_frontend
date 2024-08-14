import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, GradebookModel, GradebookService;

class GradebookServiceImpl implements GradebookService {
  @override
  Future<List<GradebookModel>> fetchGradebooks({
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
        return parseGradebooksList(data);
      } else {
        throw ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }

  List<GradebookModel> parseGradebooksList(List<dynamic> gradebooksJson) {
    if (gradebooksJson.isNotEmpty) {
      return gradebooksJson
          .map<GradebookModel>(
              (gradebooks) => GradebookModel.fromJson(gradebooks))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
