import 'package:flutter/foundation.dart';
import '../services/users_pref.dart';
import 'users_model.dart';

class UserProvider with ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<void> loadUser() async {
    final username = await UserPrefs.getUsername();
    if (username != null) {
      _user = UserModel(username: username);
    }
    notifyListeners();
  }

  Future<void> login(String username) async {
    _user = UserModel(username: username);
    await UserPrefs.saveUsername(username);
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null;
    await UserPrefs.clear();
    notifyListeners();
  }
}