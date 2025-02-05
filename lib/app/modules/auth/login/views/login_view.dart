import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/text_field_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  final _size = Get.size;
  final userdata = GetStorage();

  @override
  Widget build(BuildContext context) {
    userdata.write('mobile_number', controller.mobileNumber.value);
    return Scaffold(body: Obx(() {
      return SingleChildScrollView(
        child: Column(
          children: [
            GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SizedBox(
                width: _size.width,
                height: _size.height,
                child: Column(
                  children: [
                    SizedBox(height: 50,),
                    Container(
                      height: Get.height*.1,

                      child: new SvgPicture.asset(
                        'assets/white.svg',
                        color:AppColors.primaryColor,
                        height: 50.0,
                        width: 150.0,
                        allowDrawingOutsideViewBox: true,
                      ),
                    ),
                    Container(
                      // height: _size.width + 10,
                      width: _size.width,
                      margin: const EdgeInsets.all(20),
                      decoration: Ui.getBoxDecoration(color: Colors.white),
                      child: Form(
                        key: controller.loginFormKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(
                              height: 20,
                            ),
                            Center(
                              child: Text(
                                "Login to PayStation Merchant".tr,
                                style:  TextStyle(
                                  color: AppColors.themeAppColor,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            TextFieldWidget(
                              labelText: "Account No:".tr,
                              hintText: "Mobile Number".tr,
                              keyboardType: TextInputType.phone,
                              readOnly: false,

                              // onTapped: () {
                              //   FocusScope.of(context).requestFocus(FocusNode());
                              // },
                              initialValue: controller.mobileNumber.value,
                              onChanged: (input) => controller.mobileNumber.value = input,
                              // onSaved: (input) =>
                              // controller.currentUser.value.email = input,
                              // validator: (input) => !input!.contains('@') ? "Should be a valid email".tr : null,
                              iconData: CupertinoIcons.device_phone_portrait,
                            ),
                            TextFieldWidget(
                              labelText: "Password:".tr,
                              hintText: "••••••••••••".tr,
                              keyboardType: TextInputType.number,
                              obscureText: controller.hidePassword.value,
                              onChanged: (input) {
                                controller.password.value = input;
                              },
                              validator: (input) => input!.length < 4 ? "Should be more than 4 characters".tr : null,

                              // obscureText:
                              // Get.put(AuthController()).hidePassword.value,
                              // iconData: Icons.lock_outline,
                              iconData: CupertinoIcons.lock,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  controller.hidePassword.value = !controller.hidePassword.value;
                                },
                                color:  AppColors.themeAppColor,
                                icon: Icon(
                                  !controller.hidePassword.value ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                  color: !controller.hidePassword.value ?  AppColors.themeAppColor : Colors.grey,
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () {
                                    var data = {
                                      "mobileNumber": controller.mobileNumber.value,
                                      "imeiNumber": controller.imeiNumber.value,
                                    };

                                    Get.toNamed(Routes.Forget_pass_otp, arguments: data);
                                    print("LoginView");
                                    print(controller.mobileNumber.value);
                                    print(controller.imeiNumber.value);
                                  },
                                  child: Container(
                                    child: Text(
                                      "Forgot Password?".tr,
                                      style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryColor),
                                    ),
                                  ),
                                )
                              ],
                            ).paddingSymmetric(horizontal: 20),
                            const SizedBox(
                              height: 10,
                            ),
                            BlockButtonWidget(
                              onPressed: () {
                                Get.put(LoginController());
                                controller.login();
                              },
                              color:  AppColors.themeAppColor,
                              text: Text(
                                "Login".tr,
                                style: Get.textTheme.bodyMedium!.merge(const TextStyle(color: Colors.white)),
                              ),
                            ).paddingSymmetric(vertical: 10, horizontal: 20),
                          ],
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }));
  }
}
