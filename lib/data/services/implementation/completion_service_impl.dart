import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, CompletionModel, CompletionService, ErrorModel;

class CompletionServiceImpl implements CompletionService {
  @override
  Future<List<CompletionModel>> fetchCompletions({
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
        return parseCompletionsList(data);
      } else if (data.containsKey('statuses')) {
        final completionsJson = data['statuses'] as List<dynamic>;
        return parseCompletionsList(completionsJson);
      } else {
        throw ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }

  List<CompletionModel> parseCompletionsList(List<dynamic> completionsJson) {
    if (completionsJson.isNotEmpty) {
      return completionsJson
          .map<CompletionModel>(
              (completions) => CompletionModel.fromJson(completions))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
