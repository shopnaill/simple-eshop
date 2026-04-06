import 'package:shop_test/api/auth_api.dart';
import 'package:shop_test/api/api_client.dart';
import 'package:shop_test/models/auth_response.dart';
import 'package:shop_test/models/user.dart';
import 'package:shop_test/services/storage_service.dart';
import 'package:shop_test/utils/constants.dart';

class AuthService {
  final AuthApi _authApi = AuthApi();
  final StorageService _storage = StorageService.instance;

  Future<AuthResponse> login({
    required String username,
    required String password,
  }) async {
    final data = await _authApi.login(username: username, password: password);
    final authResponse = AuthResponse.fromJson(data);

    // Persist tokens
    await _storage.setString(AppConstants.tokenKey, authResponse.accessToken);
    await _storage.setString(
      AppConstants.refreshTokenKey,
      authResponse.refreshToken,
    );
    await _storage.setInt(AppConstants.userIdKey, authResponse.id);

    // Update API client token
    ApiClient.instance.setToken(authResponse.accessToken);

    return authResponse;
  }

  Future<User> getMe() async {
    final data = await _authApi.getMe();
    return User.fromJson(data);
  }

  Future<void> logout() async {
    await _storage.remove(AppConstants.tokenKey);
    await _storage.remove(AppConstants.refreshTokenKey);
    await _storage.remove(AppConstants.userIdKey);
    ApiClient.instance.setToken(null);
  }

  bool get isLoggedIn {
    final token = _storage.getString(AppConstants.tokenKey);
    return token != null && token.isNotEmpty;
  }

  String? get token => _storage.getString(AppConstants.tokenKey);

  int? get userId => _storage.getInt(AppConstants.userIdKey);

  void restoreToken() {
    final token = _storage.getString(AppConstants.tokenKey);
    if (token != null && token.isNotEmpty) {
      ApiClient.instance.setToken(token);
    }
  }
}
