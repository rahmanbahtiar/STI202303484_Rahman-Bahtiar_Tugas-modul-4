import 'package:dio/dio.dart';

class ApiClient {
  static Dio create({String baseUrl = 'https://jsonplaceholder.typicode.com/'}) {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(milliseconds: 5000),
      receiveTimeout: const Duration(milliseconds: 5000),
    ));
    // optional: interceptors
    dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
    return dio;
  }
}
