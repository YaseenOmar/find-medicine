import 'package:find_medicine/API/Controllers/auth_api_controller.dart';
import 'package:find_medicine/Models/API/user_model.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final SharedPreferencesController _storage =
      SharedPreferencesController.instance;

  bool _isLoggedIn = false;
  UserModel? _user;

  bool get isLoggedIn => _isLoggedIn;
  UserModel? get user => _user;

  AuthController() {
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    _isLoggedIn = await _storage.isLoggedIn();
    _user = _storage.userModel;
    update();
  }

  // 🔑 LOGIN
  Future<void> login(String token) async {
    await _storage.saveToken(token);
    _isLoggedIn = true;
    await AuthApiController().saveFcm();
    update();
  }

  // 🚪 LOGOUT
  Future<void> logout() async {
    await _storage.clearSession();
    _isLoggedIn = false;
    _user = null;
    update();
  }

  // 👤 USER
  Future<void> saveUser(UserModel user) async {
    await _storage.saveUserModel(user);
    _user = user;
    update();
  }

  // 🗑️ DELETE ACCOUNT
  Future<void> deleteAccount(String password) async {
    await AuthApiController().deleteAccount(password: password);
    await logout();
  }
}
