import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;
  static const String baseUrl = 'http://localhost:8080/api'; // Standard Spring Boot port

  ApiClient() : dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 3),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  )) {
    dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
  }
}
