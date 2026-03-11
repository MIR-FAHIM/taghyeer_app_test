
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:taghyeer/app/models/auth/login_customer_model.dart';



import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:taghyeer/app/repositories/auth_repository.dart';
import 'package:taghyeer/app/routes/app_pages.dart';

import 'package:taghyeer/app/services/auth_service.dart';
import 'package:taghyeer/common/ui.dart';
import 'package:taghyeer/service/sharedpref_service.dart';

class LoginController extends GetxController {
  //TODO: Implement LoginController

  final username = ''.obs;
  final imeiNumber = ''.obs;
  final password = ''.obs;
  final deviceToken = ''.obs;
  final errorText = ''.obs;
  final hidePassword = true.obs;
  final LocalAuthentication auth = LocalAuthentication();
  var isAuthenticated = false.obs;
  var canCheckBiometrics = false.obs;
  late GlobalKey<FormState> loginFormKey;
  @override
  void onInit() {
    username.value = Get.arguments ?? '';
    loginFormKey = GlobalKey<FormState>();


    super.onInit();
  }



  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;

    loginFormKey.currentState!.save();

    final String userNameValue = username.value.trim();
    final String passwordValue = password.value.trim();

    errorText.value = '';

    Ui.customLoaderDialog();

    try {
      final resp = await AuthRepository().userLogin(userNameValue, passwordValue);

      Get.back(); // close loader

      if (resp == null) {
        _handleLoginError('Login failed. No response from server.');
        return;
      }

      final String? message = resp['message']?.toString();

      if (message == 'Invalid credentials') {
        _handleLoginError(message!);
        return;
      }

      if(resp['id'] != null){
        final model = LoginResponseModel.fromJson(resp);

        await _handleLoginSuccess(model);
      }


    } catch (e) {
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      _handleLoginError('Something went wrong. Please try again.');
      debugPrint('Login error: $e');
    }
  }

  Future<void> _handleLoginSuccess(LoginResponseModel model) async {
    errorText.value = '';

    Get.find<AuthService>().setFirstLoggedOrNot(true);
    Get.find<AuthService>().setUser(model);



    Get.offAllNamed(Routes.ROOT);
  }

  void _handleLoginError(String message) {
    errorText.value = message;

    Get.showSnackbar(
      Ui.ErrorSnackBar(
        message: message,
        title: 'Error'.tr,
      ),
    );
  }
}
