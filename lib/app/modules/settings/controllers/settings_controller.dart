import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:taghyeer/app/routes/app_pages.dart';
import 'package:taghyeer/app/services/auth_service.dart';
import 'package:taghyeer/service/sharedpref_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


class SettingsController extends GetxController {
  final user = Rxn<dynamic>();
  final isDarkMode = false.obs;
  final GetStorage _box = GetStorage();

  @override
  void onInit() {
    super.onInit();

    loadTheme();
  }





  Future<void> logout() async {
    await SharedPreff.to.prefss.clear();
    Get.find<AuthService>().alreadyLogged.value = false;
    Get.find<AuthService>().removeCurrentUser();

  }

  void loadTheme() {
    final savedTheme = _box.read('isDarkMode') ?? false;

    isDarkMode.value = savedTheme;

    Get.changeThemeMode(
      savedTheme ? ThemeMode.dark : ThemeMode.light,
    );
  }

  Future<void> toggleTheme(bool value) async {
    isDarkMode.value = value;

    await _box.write('isDarkMode', value);

    Get.changeThemeMode(
      value ? ThemeMode.dark : ThemeMode.light,
    );
  }

}