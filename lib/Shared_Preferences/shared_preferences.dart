import 'package:find_medicine/Models/API/user_model.dart';
import 'package:find_medicine/Storage/secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SharedPreferencesController {
  SharedPreferencesController._internal();
  static final SharedPreferencesController instance =
      SharedPreferencesController._internal();

  late SharedPreferences _prefs;
  final SecureStorageController _secure = SecureStorageController.instance;

  // FLAGS ONLY
  static const String themeKey = 'theme';
  static const String langKey = 'lang';
  static const String onboardingKey = 'onboarding_seen';
  static const String loggedInKey = 'logged_in';
  static const String rememberMeKey = 'remember_me';
  static const String userModelKey = 'user_model';
  static const String fcmKey = 'fcm';

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // 🌗 Theme
  Future<void> setTheme(bool isDark) async => _prefs.setBool(themeKey, isDark);

  bool get isDarkTheme => _prefs.getBool(themeKey) ?? false;

  // 🌍 Language
  Future<void> setLanguage(String lang) async =>
      _prefs.setString(langKey, lang);

  String get language => _prefs.getString(langKey) ?? 'ar';

  //  Onboarding
  Future<void> setOnboardingSeen(bool value) async {
    await _prefs.setBool(onboardingKey, value);
  }

  bool get hasSeenOnboarding => _prefs.getBool(onboardingKey) ?? false;

  // 🔑 TOKEN (Secure)
  Future<void> saveToken(String token) async {
    await _secure.saveToken(token);
    await _prefs.setBool(loggedInKey, true);
  }

  Future<String?> get token async => _secure.getToken();

  Future<void> clearSession() async {
    await _secure.deleteToken();
    await _prefs.setBool(loggedInKey, false);
    await _prefs.remove(userModelKey);
  }

  Future<bool> isLoggedIn() async {
    final t = await token;
    return t != null && (_prefs.getBool(loggedInKey) ?? false);
  }

  // 👤 USER MODEL (Non-sensitive)
  Future<void> saveUserModel(UserModel user) async {
    await _prefs.setString(userModelKey, jsonEncode(user.toJson()));
  }

  UserModel? get userModel {
    final data = _prefs.getString(userModelKey);
    if (data == null) return null;
    return UserModel.fromJson(jsonDecode(data));
  }

  // 📧 Remember Me (EMAIL ONLY)
  Future<void> setRememberMe(String email, bool remember) async {
    if (remember) {
      await _secure.saveEmail(email);
      await _prefs.setBool(rememberMeKey, true);
    } else {
      await _secure.deleteEmail();
      await _prefs.setBool(rememberMeKey, false);
    }
  }

  Future<String?> get rememberedEmail async => _secure.getEmail();

  bool get rememberMe => _prefs.getBool(rememberMeKey) ?? false;

  // 🔔 FCM
  Future<void> setFcm(String token) async => _prefs.setString(fcmKey, token);

  String? get fcm => _prefs.getString(fcmKey);
}
