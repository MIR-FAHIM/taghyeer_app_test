import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/auth/signup/controllers/signup_controller.dart';
import 'package:paystation/app/modules/global_widgets/text_field_widget.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class NIDInputWidget extends GetWidget<SignupController> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFieldWidget(
          labelText: "NID No".tr,
          readOnly: false,
          // initialValue: '',
          initialValue: controller.userData.value.nid,
          keyboardType: TextInputType.number,
          limit: 17,
          iconData: null,
          onChanged: (input) {
            controller.userData.value.nid = input;
          },
          validator: (input) {
            if (input!.isEmpty) {
              return 'This field cannot be empty'.tr;
            } else if (input.length > 17) {
              return 'Please provide valid NID number'.tr;
            } else {
              return null;
            }
          },
          hintText: 'NID No'.tr,
          imageData: 'assets/images/nid.png',
        ),

        Container(
          padding: EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 10),
          margin: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(color:  AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: const Offset(0, 2)),
            ],
            //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Date of birth".tr,
                style: Get.textTheme.bodyText1,
                textAlign: TextAlign.start,
              ),
              SizedBox(
                // color: AppColors.primaryColor,
                width: Get.size.width,
                child: TextFormField(
                  onTap: () {
                    controller.pickDate();
                  },
                  controller: controller.dateInput,
                  keyboardType: TextInputType.phone,
                  onChanged: (input) {
                    controller.dateInput.text = input;
                  },
                  validator: (input) {
                    if (input!.isEmpty) {
                      return 'This field cannot be empty'.tr;
                    } else {
                      return null;
                    }
                  },
                  style: Get.textTheme.bodyText2,
                  textAlign: TextAlign.start,
                  cursorColor:  AppColors.themeAppColor,
                  decoration: Ui.getInputDecorationWithoutCounter(
                    hintText: 'yyyy-mm-dd',
                    imageData: 'assets/images/dob.png',
                  ),
                ),
              )
            ],
          ),
        ),
        // TextFieldWidget(
        //   labelText: "Date of birth".tr,
        //   keyboardType: TextInputType.number,
        //   readOnly: false,
        //   initialValue: '',
        //   onChanged: (input) {
        //     controller.userData.value.dob = input;
        //   },
        //   iconData: null,
        //   hintText: 'yyyy-mm-dd',
        //   imageData: 'assets/images/dob.png',
        // ),
      ],
    );
  }
}
