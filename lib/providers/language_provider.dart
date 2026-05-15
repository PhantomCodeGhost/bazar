import 'package:flutter/material.dart';
import '../core/app_strings.dart';

class LanguageOption {
  final String native;
  final String english;
  final String code;
  const LanguageOption({required this.native, required this.english, required this.code});
}

class LanguageProvider extends ChangeNotifier {
  int _selectedIndex = 0;

  static const List<LanguageOption> languages = [
    LanguageOption(native: 'English', english: 'ENGLISH', code: 'en'),
    LanguageOption(native: 'हिंदी', english: 'HINDI', code: 'hi'),
    LanguageOption(native: 'मराठी', english: 'MARATHI', code: 'mr'),
  ];

  int get selectedIndex => _selectedIndex;
  LanguageOption get selected => languages[_selectedIndex];
  String get code => selected.code;

  /// Shortcut to translate a key using current language
  String t(String key) => AppStrings.t(key, code);

  void select(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}
