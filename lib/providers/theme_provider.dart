import 'package:flutter/foundation.dart';

enum ThemeUIKit {
  generalapp,
}

class ThemeProvider extends ChangeNotifier {
  bool _isDarkTheme = false;
  bool get isDarkTheme => _isDarkTheme;

  ThemeUIKit _themeUIKit = ThemeUIKit.generalapp;
  ThemeUIKit get themeUIKit => _themeUIKit;
  set themeUIKit(ThemeUIKit val) {
    _themeUIKit = val;
    notifyListeners();
  }

  void changeTheme(bool isDarkMode) {
    _isDarkTheme = isDarkMode;
    notifyListeners();
  }
}
