import 'package:dio/dio.dart';

class DioClient {
  DioClient._internal();

  static final DioClient _instance = DioClient._internal();

  factory DioClient() => _instance;
  late final Dio dio;
  void int({String baseUri = 'https://jsonplaceholder.typicode.com/posts'}) {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUri,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(
      LogInterceptor(request: true, responseBody: true, error: true),
    );
  }
}
