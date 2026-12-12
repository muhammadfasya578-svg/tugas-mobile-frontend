import 'package:dio/dio.dart';

const baseUrl = String.fromEnvironment('API_URL', defaultValue: 'http://localhost:8000/api');

final dio = Dio(BaseOptions(
  baseUrl: baseUrl,
  connectTimeout: const Duration(seconds: 10),
  receiveTimeout: const Duration(seconds: 10),
  headers: {'Accept': 'application/json'},
));

String errorMessage(Object e) {
  if (e is DioException) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) return data['message'];
    return e.message ?? 'Gagal terhubung ke server';
  }
  return e.toString();
}
