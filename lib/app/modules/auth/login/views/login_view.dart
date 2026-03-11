import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:taghyeer/app/modules/global_widgets/block_button_widget.dart';
import 'package:taghyeer/app/modules/global_widgets/text_field_widget.dart';
import 'package:taghyeer/app/routes/app_pages.dart';
import 'package:taghyeer/common/Color.dart';
import 'package:taghyeer/common/ui.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  LoginView({super.key});

  final userdata = GetStorage();

  @override
  Widget build(BuildContext context) {
    final size = Get.size;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Obx(() {
          return Container(
            width: size.width,
            height: size.height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.themeAppColor.withOpacity(0.95),
                  AppColors.primaryColor.withOpacity(0.85),
                  Colors.white,
                ],
                stops: const [0.0, 0.35, 1.0],
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: size.height - MediaQuery.of(context).padding.top - 32,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),

                      /// Top branding section
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.18),
                              ),
                            ),
                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/Logo.png',

                                  height: 58,
                                  width: 160,
                                ),
                                const SizedBox(height: 14),
                                const Text(
                                  "Welcome Back",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Login to your account".tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      /// Login form card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 24,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Form(
                          key: controller.loginFormKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: Text(
                                  "Login to taghyeer".tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.themeAppColor,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Center(
                                child: Text(
                                  "Enter your account number and password".tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),

                              TextFieldWidget(
                                labelText: "User Name".tr,
                                hintText: "User Name".tr,
                                keyboardType: TextInputType.text,
                                readOnly: false,
                                initialValue: controller.username.value,
                                onChanged: (input) {
                                  controller.username.value = input;
                                },
                                iconData: CupertinoIcons.profile_circled,
                              ),

                              const SizedBox(height: 16),

                              TextFieldWidget(
                                labelText: "Password:".tr,
                                hintText: "••••••••••••".tr,
                                keyboardType: TextInputType.text,
                                obscureText: controller.hidePassword.value,
                                onChanged: (input) {
                                  controller.password.value = input;
                                },
                                validator: (input) {
                                  if (input == null || input.trim().length < 4) {
                                    return "Should be 6 digits".tr;
                                  }
                                  return null;
                                },
                                iconData: CupertinoIcons.lock,
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    controller.hidePassword.value = !controller.hidePassword.value;
                                  },
                                  icon: Icon(
                                    controller.hidePassword.value
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: controller.hidePassword.value
                                        ? Colors.grey
                                        : AppColors.themeAppColor,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 10),

                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () {
                                    final data = {
                                      "mobileNumber": controller.username.value,
                                      "imeiNumber": controller.imeiNumber.value,
                                    };
                                    Get.toNamed(Routes.Forget_pass_otp, arguments: data);
                                  },
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                    minimumSize: Size.zero,
                                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    "Forgot Password?".tr,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryColor,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 18),

                              SizedBox(
                                width: double.infinity,
                                child: BlockButtonWidget(
                                  onPressed: () {
                                    userdata.write('mobile_number', controller.username.value);
                                    controller.login();
                                  },
                                  color: AppColors.themeAppColor,
                                  text: Text(
                                    "Login".tr,
                                    style: Get.textTheme.bodyMedium?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ),

                              if (controller.errorText.value.isNotEmpty) ...[
                                const SizedBox(height: 18),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.redTextColor.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: AppColors.redTextColor.withOpacity(0.2),
                                    ),
                                  ),
                                  child: Text(
                                    controller.errorText.value,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.redTextColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      Text(
                        "Secure merchant access".tr,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}