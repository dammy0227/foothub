import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';

final box = GetStorage();

class ApiClient {
  final Dio _dio;

  ApiClient()
    : _dio = Dio(
        BaseOptions(
          baseUrl: "https://ecommerce-wjzi.onrender.com/api",
          connectTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
          headers: {'Content-Type': 'application/json'},
        ),
      ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = box.read('token');
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          if (kDebugMode)
            print("API Request → ${options.method} ${options.uri}");
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode)
            print("API Response ← ${response.statusCode} ${response.data}");
          return handler.next(response);
        },
        onError: (e, handler) {
          if (kDebugMode) {
            print("API Error: ${e.response?.statusCode} ${e.message}");
            if (e.response?.statusCode == 429) {
              print("Rate limit hit! Try again later.");
            } else if (e.type == DioExceptionType.connectionTimeout ||
                e.type == DioExceptionType.receiveTimeout) {
              print("Server is slow or offline. Try again later.");
            }
          }
          return handler.next(e);
        },
      ),
    );
  }

  Dio get client => _dio;

  Future<Response> get(String path, {Map<String, dynamic>? queryParams}) async {
    return _dio.get(path, queryParameters: queryParams);
  }

  Future<Response> post(String path, {dynamic data}) async {
    return _dio.post(path, data: data);
  }
}
