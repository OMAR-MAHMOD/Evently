import 'package:flutter/material.dart';

class AppConfigProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  String local = "en";
  void changetheme(ThemeMode newtheme) {
    themeMode = newtheme;
    notifyListeners();
  }

  void changeLocal(String local) {
    this.local = local;
    notifyListeners();
  }
}
