import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, LearningPathModel, LearningPathService;

class LearningPathServiceImpl implements LearningPathService {
  @override
  Future<List<LearningPathModel>> fetchLearningPath({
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
        return parseLearningPathsList(data);
      } else {
        throw ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }

  @override
  Future<dynamic> sendLearningPathEnrolled(Map<String, dynamic> data) async {
    final url = Uri.parse("${AppApi.domain}/${AppApi.restEndpoint}");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: data,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data is List<dynamic>) {
        return parseLearningPathsList(data);
      } else {
        return ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }

  List<LearningPathModel> parseLearningPathsList(List<dynamic> learningPath) {
    if (learningPath.isNotEmpty) {
      return learningPath
          .map<LearningPathModel>(
              (learningPath) => LearningPathModel.fromJson(learningPath))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
