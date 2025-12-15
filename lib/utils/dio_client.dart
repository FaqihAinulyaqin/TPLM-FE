import 'package:dio/dio.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();

  late Dio _dio;
  String? _token;

  factory DioClient() {
    return _instance;
  }

  DioClient._internal() {
    _dio = Dio();
    _setupInterceptors();
  }

  void _setupInterceptors() {
    // Request interceptor to add token to all requests
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (_token != null && _token!.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $_token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          // Handle 401 - token expired
          if (error.response?.statusCode == 401) {
            // Token expired - trigger logout
            _token = null;
          }
          return handler.next(error);
        },
      ),
    );
  }

  Dio get dio => _dio;

  void saveToken(String token) {
    _token = token;
  }

  String? getToken() {
    return _token;
  }

  void clearToken() {
    _token = null;
  }
}
