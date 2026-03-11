import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:taghyeer/common/Color.dart';
import 'translation_service.dart';

class SettingsService extends GetxService {
  late GetStorage _box;
  final isDarkMode = false.obs;
  SettingsService() {
    _box = GetStorage();
  }

  // Get Light Theme
  ThemeData getLightTheme() {
    return ThemeData(
      primaryColor: AppColors.themeAppColor,
      floatingActionButtonTheme: FloatingActionButtonThemeData(elevation: 0, foregroundColor: AppColors.themeAppColor),
      scaffoldBackgroundColor: Colors.white,
      brightness: Brightness.light,
      dividerColor: Colors.grey.shade800,
      focusColor: AppColors.themeAppColor,
      hintColor: Colors.grey,
      splashColor: Colors.grey.shade200,
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.themeAppColor),
      ),
      appBarTheme: AppBarTheme(backgroundColor: Colors.white),
      colorScheme: ColorScheme.light(primary: AppColors.themeAppColor, secondary: AppColors.themeAppColor),
      textTheme: _getTextTheme(AppColors.themeAppColor, Colors.black),
    );
  }

  // Get Dark Theme
  ThemeData getDarkTheme() {
    return ThemeData(
      primaryColor: AppColors.themeAppColor,
      floatingActionButtonTheme: FloatingActionButtonThemeData(elevation: 0, foregroundColor: AppColors.themeAppColor),
      scaffoldBackgroundColor: Colors.black,
      brightness: Brightness.dark,
      dividerColor: Colors.grey.shade400,
      focusColor: AppColors.themeAppColor,
      hintColor: Colors.grey,
      splashColor: Colors.grey.shade700,
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.themeAppColor),
      ),
      appBarTheme: AppBarTheme(backgroundColor: Colors.black),
      colorScheme: ColorScheme.dark(primary: AppColors.themeAppColor, secondary: AppColors.themeAppColor),
      textTheme: _getTextTheme(AppColors.themeAppColor, Colors.white),
    );
  }

  // Helper method for textTheme (used in both light and dark themes)
  TextTheme _getTextTheme(Color primaryColor, Color textColor) {
    return TextTheme(
      titleLarge: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w700, color: primaryColor, height: 1.3),
      headlineSmall: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w700, color: textColor, height: 1.3),
      headlineMedium: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w400, color: textColor, height: 1.3),
      displaySmall: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w700, color: textColor, height: 1.3),
      displayMedium: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w700, color: primaryColor, height: 1.4),
      displayLarge: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w300, color: textColor, height: 1.4),
      titleSmall: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600, color: textColor, height: 1.2),
      titleMedium: TextStyle(fontSize: 13.0, fontWeight: FontWeight.w400, color: primaryColor, height: 1.2),
      bodyMedium: TextStyle(fontSize: 13.0, fontWeight: FontWeight.w600, color: textColor, height: 1.2),
      bodyLarge: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w400, color: textColor, height: 1.2),
      bodySmall: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w300, color: primaryColor, height: 1.2),
    );
  }

  // Get current theme mode from storage
  ThemeMode getThemeMode() {
    String? _themeMode = GetStorage().read<String>('theme_mode');
    switch (_themeMode) {
      case 'ThemeMode.light':
        _setSystemUIOverlayStyle(Brightness.light);
        return ThemeMode.light;
      case 'ThemeMode.dark':
        _setSystemUIOverlayStyle(Brightness.dark);
        return ThemeMode.dark;
      default:
        _setSystemUIOverlayStyle(Brightness.light);
        return ThemeMode.light;
    }
  }

  // Helper method to update system UI overlay style
  void _setSystemUIOverlayStyle(Brightness brightness) {
    SystemChrome.setSystemUIOverlayStyle(
      brightness == Brightness.dark
          ? SystemUiOverlayStyle.dark.copyWith(systemNavigationBarColor: Colors.black87)
          : SystemUiOverlayStyle.light.copyWith(systemNavigationBarColor: Colors.white),
    );
  }

  // Get current locale from storage
  Locale getLocale() {
    String? _locale = GetStorage().read<String>('language');
    if (_locale == null || _locale.isEmpty) {
      _locale = 'bn_BD';
    }
    return Get.find<TranslationService>().fromStringToLocale(_locale);
  }

  // Toggle theme and save to storage
  Future<void> toggleTheme(bool value) async {
    await _saveTheme(value ? 'ThemeMode.dark' : 'ThemeMode.light');
     isDarkMode.value = value;
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  // Save theme mode to GetStorage
  Future<void> _saveTheme(String theme) async {
    await GetStorage().write('theme_mode', theme);
  }
}