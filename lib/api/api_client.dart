import 'package:dio/dio.dart';
import 'package:shop_test/utils/constants.dart';

class ApiClient {
  ApiClient._();

  static final ApiClient instance = ApiClient._();

  late final Dio dio;
  String? _token;

  void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: Duration(milliseconds: AppConstants.connectTimeout),
        receiveTimeout: Duration(milliseconds: AppConstants.receiveTimeout),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (_token != null && _token!.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $_token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          return handler.next(error);
        },
      ),
    );
  }

  void setToken(String? token) {
    _token = token;
  }

  /// Generic GET request
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return dio.get(path, queryParameters: queryParameters);
  }

  /// Generic POST request
  Future<Response> post(String path, {dynamic data}) async {
    return dio.post(path, data: data);
  }

  /// Generic PUT request
  Future<Response> put(String path, {dynamic data}) async {
    return dio.put(path, data: data);
  }

  /// Generic DELETE request
  Future<Response> delete(String path) async {
    return dio.delete(path);
  }
}
