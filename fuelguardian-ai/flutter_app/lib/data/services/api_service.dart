import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(baseUrl: 'http://localhost:8000');
});

class ApiService {
  ApiService({required this.baseUrl}) : _dio = Dio(BaseOptions(baseUrl: baseUrl));

  final String baseUrl;
  final Dio _dio;

  Future<Map<String, dynamic>> fetchDemoRun() async {
    final response = await _dio.get('/control-tower/demo');
    return Map<String, dynamic>.from(response.data as Map);
  }

  Future<Map<String, dynamic>> runSimulation({int minutesAhead = 240}) async {
    final response = await _dio.get(
      '/simulation/what-if',
      queryParameters: {'minutes_ahead': minutesAhead},
    );
    return Map<String, dynamic>.from(response.data as Map);
  }
}
