import 'package:get/get.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  bool _isDarkTheme = false;
  final SharedPreferencesController _storage =
      SharedPreferencesController.instance;

  bool get isDarkTheme => _isDarkTheme;

  ThemeController() {
    _loadThemePreference();
  }

  void _loadThemePreference() async {
    _isDarkTheme = _storage.isDarkTheme;
    update();
  }

  Future<void> toggleTheme() async {
    _isDarkTheme = !_isDarkTheme;
    await _storage.setTheme(_isDarkTheme);
    update();
  }
}
