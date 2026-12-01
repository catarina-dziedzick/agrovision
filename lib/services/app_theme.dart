import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppThemeController extends ChangeNotifier {
  AppThemeController._(this._isDarkMode);

  static const _preferenceKey = 'dark_mode_enabled';

  bool _isDarkMode;

  bool get isDarkMode => _isDarkMode;

  static Future<AppThemeController> load() async {
    final preferences = await SharedPreferences.getInstance();
    return AppThemeController._(preferences.getBool(_preferenceKey) ?? false);
  }

  Future<void> setDarkMode(bool enabled) async {
    if (_isDarkMode == enabled) return;

    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_preferenceKey, enabled);
    _isDarkMode = enabled;
    notifyListeners();
  }
}
