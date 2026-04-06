class AppConstants {
  AppConstants._();

  // API
  static const String baseUrl = 'https://dummyjson.com';
  static const int connectTimeout = 15000; // ms
  static const int receiveTimeout = 15000; // ms

  // Storage Keys
  static const String tokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';

  // Pagination
  static const int pageSize = 10;
}
