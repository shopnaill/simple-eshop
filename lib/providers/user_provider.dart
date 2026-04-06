import 'package:flutter/foundation.dart';
import 'package:shop_test/models/user.dart';
import 'package:shop_test/services/user_service.dart';

class UserProvider extends ChangeNotifier {
  final UserService _userService = UserService();

  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchUser(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _userService.getById(id);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
