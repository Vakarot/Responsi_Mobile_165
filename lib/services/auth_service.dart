import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static const String _usersBoxName = 'users';
  static const String _currentUserKey = 'current_user';

  Future<Box<User>> _getUsersBox() async {
    return await Hive.openBox<User>(_usersBoxName);
  }

  Future<bool> register(String username, String password) async {
    try {
      final box = await _getUsersBox();

      final existingUser = box.values.firstWhere(
        (user) => user.username == username,
        orElse: () => User(username: '', password: ''),
      );

      if (existingUser.username.isNotEmpty) {
        return false;
      }

      final newUser = User(username: username, password: password);
      await box.put(username, newUser);

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> login(String username, String password) async {
    try {
      final box = await _getUsersBox();

      final user = box.get(username);

      if (user == null || user.password != password) {
        return false;
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_currentUserKey, username);

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  Future<String?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_currentUserKey);
  }

  Future<bool> isLoggedIn() async {
    final username = await getCurrentUser();
    return username != null && username.isNotEmpty;
  }

  Future<List<User>> getAllUsers() async {
    try {
      final box = await _getUsersBox();
      return box.values.toList();
    } catch (e) {
      return [];
    }
  }

  Future<User?> getUserByUsername(String username) async {
    try {
      final box = await _getUsersBox();
      return box.get(username);
    } catch (e) {
      return null;
    }
  }
}
