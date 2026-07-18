import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _boxName = "settings";
  static const String _themeKey = "darkMode";

  late Box _box;

  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  ThemeProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    _box = await Hive.openBox(_boxName);

    final bool isDark = _box.get(_themeKey, defaultValue: false);

    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;

    await _box.put(_themeKey, isDarkMode);

    notifyListeners();
  }

  Future<void> setTheme(bool dark) async {
    _themeMode = dark ? ThemeMode.dark : ThemeMode.light;

    await _box.put(_themeKey, dark);

    notifyListeners();
  }
}
