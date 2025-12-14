import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:paystation/app/models/icon_model.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/text_field_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';
import 'package:paystation/service/sharedpref_service.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/check_phone_number_controller.dart';

class CheckPhoneNumberView extends GetView<CheckPhoneNumberController> {
  final userdata = GetStorage();
  @override
  Widget build(BuildContext context) {
    final _size = Get.size;
    // Get.find<CheckPhoneNumberController>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        userdata.write('imeiNumber', controller.imei.value);

        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SizedBox(
            width: _size.width,
            height: _size.height,
            child: Stack(
              children: [
                Form(
                  key: controller.mobileFormKey,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 70,
                        ),
                        Center(
                          child: SizedBox(
                            height: Get.size.width * .35,
                            width: Get.size.width * .5,
                            child: new SvgPicture.asset(
                              'assets/white.svg',
                              color: AppColors.primaryColor,
                              height: 50.0,
                              width: 150.0,
                              allowDrawingOutsideViewBox: true,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(
                            10.0,
                          ),
                          child: Text(
                            'Login / Register with mobile number'.tr,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                            ),
                            textAlign: TextAlign.start,
                          ),
                        ),

                        TextFieldWidget(
                          labelText: "Mobile No".tr,
                          initialValue: controller.textEditingController.text,
                          keyboardType: TextInputType.phone,
                          hasDropdown: true,
                          limit: 11,
                          dropDownData: const [
                            "assets/sim/gp.png",
                            "assets/sim/robi.png",
                            "assets/sim/bl.png",
                            "assets/sim/art.png",
                            "assets/sim/teletalk.png",
                          ],
                          initialDropDownValue: controller.simOperator.value,
                          hintText: 'Mobile Number'.tr,
                          onChanged: (input) {
                            controller.textEditingController.text = input;
                            controller.userData.value.customerMobileNumber =
                                input;
                            SharedPreff.to.prefss.setString(
                                "mobile",
                                controller.userData.value.customerMobileNumber
                                    .toString());
                            if (controller.textEditingController.text.length ==
                                11) {
                              controller.isValidPhone.value = true;
                            } else {
                              controller.isValidPhone.value = false;
                            }
                            for (var item in simOperators) {
                              print(item.title);
                              if (controller.textEditingController.text.length >
                                  3) {
                                if (controller.textEditingController.text
                                        .substring(0, 3) ==
                                    item.title) {
                                  print(controller.textEditingController.text
                                          .substring(0, 3) ==
                                      item.title);
                                  controller.simOperator.value = item.image!;
                                }
                              }
                            }
                          },
                          validator: (input) {
                            // return !input!.startsWith('\+') && !input.startsWith('00')
                            //     ? "Should be valid mobile number with country code"
                            //     : null;

                            return input!.length < 11 || input.length > 11
                                ? 'Please enter valid number'
                                : null;
                          },
                          iconData: CupertinoIcons.device_phone_portrait,
                        ),
                        // Container(
                        //   padding: EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 0),
                        //   margin: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                        //   decoration: BoxDecoration(
                        //     color: Colors.white,
                        //     borderRadius: BorderRadius.all(Radius.circular(10)),
                        //     boxShadow: [
                        //       BoxShadow(color: AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: Offset(0, 2)),
                        //     ],
                        //     //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
                        //   ),
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.stretch,
                        //     children: [
                        //       Text(
                        //         "Mobile No".tr,
                        //         style: Get.textTheme.bodyText1,
                        //         textAlign: TextAlign.start,
                        //       ),
                        //       Row(
                        //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //         children: [
                        //           Container(
                        //             width: Get.size.width * .6,
                        //             child: PhoneFieldHint(
                        //               child: TextField(
                        //                 keyboardType: TextInputType.phone,
                        //
                        //                 onChanged: (input) {
                        //                   controller.textEditingController.text = input;
                        //                   print(input);
                        //                   print(controller.textEditingController.text.substring(0, 3));
                        //                   for (var item in simOperators) {
                        //                     print(item.title);
                        //                     if (controller.textEditingController.text.length > 3) {
                        //                       if (controller.textEditingController.text.substring(0, 3) == item.title) {
                        //                         print(controller.textEditingController.text.substring(0, 3) == item.title);
                        //                         controller.simOperator.value = item.image!;
                        //                       }
                        //                     }
                        //                   }
                        //                   controller.textEditingController.selection =
                        //                       TextSelection.fromPosition(TextPosition(offset: controller.textEditingController.text.length < 3 ? 2 : controller.textEditingController.text.length));
                        //                 },
                        //                 controller: controller.textEditingController,
                        //                 style: Get.textTheme.bodyText2,
                        //                 // obscureText: false,
                        //                 //textAlign: TextAlign.start,
                        //                 cursorColor: AppColors.themeAppColor,
                        //                 decoration: Ui.getInputDecoration(
                        //                   hintText: '',
                        //                   iconData: CupertinoIcons.device_phone_portrait,
                        //                 ),
                        //               ),
                        //             ),
                        //           ),
                        //           Padding(
                        //               padding: const EdgeInsets.only(right: 15.0),
                        //               child: controller.simOperator.value != ''
                        //                   ? Image.asset(
                        //                       controller.simOperator.value,
                        //                       height: 25,
                        //                       width: 25,
                        //                     )
                        //                   : Text(controller.simOperator.value)),
                        //         ],
                        //       )
                        //     ],
                        //   ),
                        // ),
                        const SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: Row(
                            children: [
                              Checkbox(
                                value: controller.isChecked.value,
                                onChanged: (value) {
                                  controller.isChecked.value = value!;
                                },
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.toNamed(Routes.TERMCONDITION);
                                },
                                child: Text(
                                  'I agree to your terms and condition'.tr,
                                  style: TextStyle(
                                      color: Get.theme.primaryColor,
                                      fontSize: 12),
                                ).paddingSymmetric(vertical: 5, horizontal: 1),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: Row(
                            children: [
                              Checkbox(
                                value: controller.isCheckedPayment.value,
                                onChanged: (value) {
                                  controller.isCheckedPayment.value = value!;
                                },
                              ),
                              GestureDetector(
                                onTap: () {
                                  launchURL();
                                },
                                child: Text(
                                  'I agree to your payment policy'.tr,
                                  style: TextStyle(
                                      color: Get.theme.primaryColor,
                                      fontSize: 12),
                                ).paddingSymmetric(vertical: 5, horizontal: 1),
                              ),
                            ],
                          ),
                        ),
                        Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 2.0, horizontal: 15),
                                child: BlockButtonWidget(
                                  width: size.width * .13,
                                  radius: 50,
                                  onPressed: () {
                                    if (controller.isValidPhone.isTrue) {
                                      if (controller.isChecked.value &&
                                          controller.isCheckedPayment.value) {
                                        controller.checkNumberDuplicacy();
                                      } else {
                                        Get.showSnackbar(Ui.ErrorSnackBar(
                                            message:
                                                'Please, Accept our terms and condition'
                                                    .tr,
                                            title: 'error'.tr));
                                      }
                                    } else {
                                      Get.showSnackbar(Ui.ErrorSnackBar(
                                          message:
                                              'Please, Enter Valid Mobile Number'
                                                  .tr,
                                          title: 'Error'.tr));
                                    }
                                  },
                                  color: controller.isChecked.isTrue &&
                                          controller.isValidPhone.isTrue
                                      ? Get.theme.primaryColor
                                      : Colors.grey,
                                  text: const Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                ))),
                        SizedBox(
                          height: 50,
                        ),
                        // BlockButtonWidget(
                        //   width: size.width * .8,
                        //   radius: 50,
                        //   onPressed: () {
                        //
                        //     Get.toNamed(Routes.WEBVIEW, arguments: {
                        //       'paymentURL': 'https://teletalk.telepaybd.com/payment',
                        //       'title': 'Teletalk Recharge'
                        //     });
                        //
                        //   },
                        //   color: Get.theme.primaryColor,
                        //   text: Text('TelePay Plus', style: TextStyle(color: Colors.white),),
                        // )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  launchURL() async {
    final String googleMapslocationUrl =
        "http://paystation.com.bd/Payment_Facilitation_Agreement_Sample_v2.pdf";
    final String encodedURl = Uri.encodeFull(googleMapslocationUrl);
    if (await canLaunch(encodedURl)) {
      await launch(encodedURl);
    } else {
      print('Could not launch $encodedURl');
      throw 'Could not launch $encodedURl';
    }
  }
}
