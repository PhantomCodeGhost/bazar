import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static TextStyle get _dmMono => GoogleFonts.dmMono();
  static TextStyle get _syne => GoogleFonts.syne();

  // Heading styles using Syne - changed to getters
  static TextStyle get headingXL => _syne.copyWith(
    fontSize: 30, fontWeight: FontWeight.w800, color: AppColors.white,
  );
  static TextStyle get headingLG => _syne.copyWith(
    fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.white,
  );
  static TextStyle get headingMD => _syne.copyWith(
    fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.white,
  );
  static TextStyle get headingSM => _syne.copyWith(
    fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.white,
  );
  static TextStyle get headingXS => _syne.copyWith(
    fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.white,
  );

  // Body styles using DM Mono - changed to getters
  static TextStyle get bodyLG => _dmMono.copyWith(
    fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.white,
  );
  static TextStyle get bodyMD => _dmMono.copyWith(
    fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.white,
  );
  static TextStyle get bodySM => _dmMono.copyWith(
    fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.grey,
  );
  static TextStyle get bodyXS => _dmMono.copyWith(
    fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.grey,
  );
  static TextStyle get label => _dmMono.copyWith(
    fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 1.8,
    color: AppColors.grey,
  );
  static TextStyle get tiny => _dmMono.copyWith(
    fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.greyDim,
  );

  static ThemeData get themeData {
    return ThemeData(
      brightness: AppColors.isLightMode ? Brightness.light : Brightness.dark,
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: AppColors.isLightMode 
        ? ColorScheme.light(
            primary: AppColors.green,
            secondary: AppColors.teal,
            surface: AppColors.card,
            error: AppColors.red,
          )
        : ColorScheme.dark(
            primary: AppColors.green,
            secondary: AppColors.teal,
            surface: AppColors.card,
            error: AppColors.red,
          ),
      textTheme: TextTheme(
        headlineLarge: headingXL,
        headlineMedium: headingLG,
        headlineSmall: headingMD,
        titleLarge: headingSM,
        titleMedium: headingXS,
        bodyLarge: bodyLG,
        bodyMedium: bodyMD,
        bodySmall: bodySM,
        labelLarge: label,
        labelSmall: tiny,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bg,
        elevation: 0,
        titleTextStyle: _dmMono.copyWith(
          fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.white,
        ),
        iconTheme: IconThemeData(color: AppColors.grey),
      ),
      cardTheme: CardThemeData(
        color: AppColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.border),
        ),
        elevation: 0,
        margin: EdgeInsets.zero,
      ),
      dividerTheme: DividerThemeData(
        color: AppColors.border,
        space: 20,
        thickness: 1,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      useMaterial3: true,
    );
  }
}
