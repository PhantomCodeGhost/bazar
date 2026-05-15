import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ThemeProvider extends ChangeNotifier {
  bool get isLightMode => AppColors.isLightMode;

  void toggleTheme() {
    AppColors.isLightMode = !AppColors.isLightMode;
    notifyListeners();
  }
}
