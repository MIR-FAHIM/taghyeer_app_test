import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:paystation/common/Color.dart';

import '../../common/ui.dart';

import 'translation_service.dart';

class SettingsService extends GetxService {
  late GetStorage _box;

  SettingsService() {
    _box = GetStorage();
  }

  ThemeData getLightTheme() {
    // TODO change font dynamically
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
          style: TextButton.styleFrom(primary: AppColors.themeAppColor),
        ),
        appBarTheme: AppBarTheme(backgroundColor: Colors.white),
        colorScheme: ColorScheme.light(primary: AppColors.themeAppColor, secondary: AppColors.themeAppColor),
        textTheme: TextTheme(
          headline6: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w700, color: AppColors.themeAppColor, height: 1.3),
          headline5: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w700, color: Colors.black, height: 1.3),
          headline4: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w400, color: Colors.black, height: 1.3),
          headline3: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w700, color: Colors.black, height: 1.3),
          headline2: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w700, color: AppColors.themeAppColor, height: 1.4),
          headline1: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w300, color: Colors.black, height: 1.4),
          subtitle2: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600, color: Colors.black, height: 1.2),
          subtitle1: TextStyle(fontSize: 13.0, fontWeight: FontWeight.w400, color: AppColors.themeAppColor, height: 1.2),
          bodyText2: TextStyle(fontSize: 13.0, fontWeight: FontWeight.w600, color: Colors.black, height: 1.2),
          bodyText1: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w400, color: Colors.black, height: 1.2),
          caption: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w300, color: AppColors.themeAppColor, height: 1.2),
        ));
  }

  ThemeMode getThemeMode() {
    String? _themeMode = GetStorage().read<String>('theme_mode');
    switch (_themeMode) {
      case 'ThemeMode.light':
        SystemChrome.setSystemUIOverlayStyle(
          SystemUiOverlayStyle.light.copyWith(systemNavigationBarColor: Colors.white),
        );
        return ThemeMode.light;
      case 'ThemeMode.dark':
        SystemChrome.setSystemUIOverlayStyle(
          SystemUiOverlayStyle.dark.copyWith(systemNavigationBarColor: Colors.black87),
        );
        return ThemeMode.dark;
      default:
        SystemChrome.setSystemUIOverlayStyle(
          SystemUiOverlayStyle.light.copyWith(systemNavigationBarColor: Colors.white),
        );
        return ThemeMode.light;
    }
  }

  Locale getLocale() {
    String? _locale = GetStorage().read<String>('language');
    print(_locale);
    if (_locale == null || _locale.isEmpty) {
      _locale = 'bn_BD';
    }
    return Get.find<TranslationService>().fromStringToLocale(_locale);
  }
}
