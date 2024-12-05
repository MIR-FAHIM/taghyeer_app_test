import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:paystation/app/modules/auth/signup/controllers/signup_controller.dart';
import 'package:paystation/common/Color.dart';

class NIDImage extends GetWidget<SignupController> {
  RangeValues _currentRangeValues = const RangeValues(0, 12);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding:
              const EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
          margin:
              const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  color: AppColors.themeAppColor.withOpacity(0.2),
                  blurRadius: 2,
                  offset: const Offset(0, 2)),
            ],
            //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Merchant Image".tr,
                style: Get.textTheme.bodyMedium,
                textAlign: TextAlign.start,
              ),
              const SizedBox(
                height: 10,
              ),
              Obx(() {
                return Center(
                  child: Container(
                    height: Get.width * .3,
                    width: Get.width * .3,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(
                          width: 2,
                          color: AppColors.themeAppColor,
                        )),
                    child: GestureDetector(
                      onTap: () {
                        controller.getImage(ImageSource.camera, 'user');
                      },
                      child: controller.userImage.value != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: Image.memory(
                                base64Decode(
                                  controller.userImage.value,
                                ),
                                // height: Get.size.width * .45,
                                // width: Get.size.width,
                                fit: BoxFit.fill,
                              ),
                            )
                          : Icon(
                              Icons.camera_alt_outlined,
                              color: AppColors.themeAppColor,
                              size: 30,
                            ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(
          height: 150,
        ),
      ],
    );
  }
}
