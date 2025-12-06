import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:rasta_ai/models/category_model.dart';
import 'package:rasta_ai/network/ApiResponse.dart';

class ApiService {
  // Use MockAPI or JSON Server
  static const String baseUrl =
      'https://67b743182bddacfb270e5aeb.mockapi.io/category';

  Future<ApiResponse> fetchCategories() async {
    try {
      final response = await http
          .get(
            Uri.parse(baseUrl),
            // headers: {'Content-Type': 'application/json'},
          )
          .timeout(Duration(seconds: 30));

      if (response.statusCode == 200) {
        if (response.body.isEmpty) {
          return ApiResponse.failure(
            message: 'Empty response',
            error: 'Server returned empty response',
          );
        }
        List<dynamic> data = json.decode(response.body);

        if (data.isNotEmpty) {
          final interestAreaData = data
              .map((json) => CategoryModel.fromJson(json))
              .toList();
          return ApiResponse.success(
            data: interestAreaData,
            message: 'Categories fetched successfully',
          );
        } else {
          return ApiResponse.failure(
            message: 'NoDataFound',
            error: 'No Categories found',
          );
        }
      } else {
        return ApiResponse.failure(
          message: 'somethingWentWrong',
          error: 'HTTP ${response.statusCode}',
        );
      }
    } catch (e) {
      return ApiResponse.failure(
        message: 'somethingWentWrong',
        error: e.toString(),
      );
    }
  }
}
