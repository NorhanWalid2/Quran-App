import 'package:dio/dio.dart';

class AzkharApiService {
  final Dio dio;
  final String baseUrl = 'https://alquran.vip/APIs/azkar';

  AzkharApiService(this.dio);

  Future<Map<String, dynamic>> get() async {
    final response = await dio.get(baseUrl);

    print('Response type: ${response.data.runtimeType}');
    print('Response data: ${response.data}');

    if (response.data == null || response.data is! Map) {
      throw Exception('❌ API did not return a valid Map');
    }

    return response.data;
  }
}
