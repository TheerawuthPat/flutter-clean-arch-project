import 'package:dio/dio.dart';
import '../../app/config/env.dart';

Dio buildDio(AppConfig cfg) {
  final dio = Dio(BaseOptions(
    baseUrl: cfg.apiBaseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 20),
    headers: {'Content-Type': 'application/json'},
  ));

  if (cfg.enableLogging) {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }
  return dio;
}