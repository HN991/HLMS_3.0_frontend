import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, CompanyModel, CompanyService, ErrorModel;

class CompanyServiceImpl implements CompanyService {
  @override
  Future<List<CompanyModel>> fetchCompany({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  }) async {
    try {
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
          return parseCompanyList(data);
        } else if (data.containsKey('companies')) {
          final companyJson = data['companies'] as List<dynamic>;
          return parseCompanyList(companyJson);
        } else {
          throw ErrorModel.fromJSon(data);
        }
      } else {
        throw Exception("Failed to get data: ${response.statusCode}");
      }
    } catch (e) {
      print('Error in fetchCourse: $e');
      rethrow;
    }
  }

  List<CompanyModel> parseCompanyList(List<dynamic> companyJson) {
    if (companyJson.isNotEmpty) {
      return companyJson
          .map<CompanyModel>((company) => CompanyModel.fromJson(company))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
