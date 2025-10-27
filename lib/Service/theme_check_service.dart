import 'dart:ui';

class ThemeCheckService {
  static final ThemeCheckService _instance = ThemeCheckService._internal();

  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void enableDarkMode(bool mode, {VoidCallback? onChange}) {
    _isDarkMode = mode;
    onChange?.call();
  }

  factory ThemeCheckService() {
    return _instance;
  }

  ThemeCheckService._internal();
}
