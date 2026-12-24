import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this.locale);
  bool darkMode = false;
  Locale locale;

  void setDarkMode(bool value) {
    if (darkMode == value) return;
    darkMode = value;
    notifyListeners();
  }

  void setLocale(Locale value) {
    if (locale == value) return;
    locale = value;
    notifyListeners();
  }
}
