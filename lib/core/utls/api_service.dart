import 'package:dio/dio.dart';

class ApiServices {
  final Dio dio;
  final String baseUrl = 'https://api.alquran.cloud/v1/';
  ApiServices(this.dio);

  Future<Map<String, dynamic>> get({required String endpoint}) async {
    final response = await dio.get(baseUrl + endpoint);
    if (response.data == null) {
      throw Exception('❌ API returned null response');
    }

    final data = response.data;
    if (data is! Map<String, dynamic>) {
      throw Exception('❌ API did not return a valid Map structure');
    }

    if (data['data'] == null) {
      throw Exception('❌ "data" key is null in the API response');
    }

    return response.data;
  }
}
