import 'package:shop_test/api/user_api.dart';
import 'package:shop_test/models/user.dart';

class UserService {
  final UserApi _userApi = UserApi();

  Future<User> getById(int id) async {
    final data = await _userApi.getById(id);
    return User.fromJson(data);
  }

  Future<List<User>> search(String query) async {
    final data = await _userApi.search(query);
    final users = data['users'] as List<dynamic>? ?? [];
    return users.map((e) => User.fromJson(e as Map<String, dynamic>)).toList();
  }
}
