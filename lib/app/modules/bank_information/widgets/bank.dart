import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/bank_model.dart';
import 'package:paystation/app/modules/bank_information/controllers/bank_information_controller.dart';
import 'package:paystation/app/modules/global_widgets/drop_down_search_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';

class BankWidget extends GetWidget<BankInformationController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Card(
              elevation: 2,
              child: SizedBox(
                height: size.width * .24,
                width: size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0, top: 4),
                      child: Text(
                        "Account Holder Name".tr,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: size.width,
                      child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: controller.bankAccountController.value,
                        autofocus: false,
                        validator: (input) => input!.isNotEmpty
                            ? "This field is required".tr
                            : null,
                        obscureText: false,
                        textAlign: TextAlign.start,
                        cursorColor: AppColors.themeAppColor,
                        decoration: InputDecoration(
                          hintText: "Enter Account Holder Name".tr,
                          hintStyle: TextStyle(fontSize: 13),
                          focusColor: AppColors.themeAppColor,
                          border: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                          focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                          enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Card(
              elevation: 2,
              child: SizedBox(
                height: size.width * .25,
                width: size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0, top: 8),
                      child: Text(
                        "Account No".tr,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: size.width,
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        controller: controller.accountNoController.value,
                        autofocus: true,
                        validator: (input) => input!.isNotEmpty
                            ? "This field is required".tr
                            : null,
                        obscureText: false,
                        textAlign: TextAlign.start,
                        cursorColor: AppColors.themeAppColor,
                        decoration: InputDecoration(
                          hintText: "Enter Account No".tr,
                          hintStyle: TextStyle(fontSize: 13),
                          focusColor: AppColors.themeAppColor,
                          border: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                          focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                          enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            height: 80,
            width: Get.width*.9,
            decoration: Ui.getBoxDecoration(
                color: AppColors.primaryLightColor.withOpacity(.8), radius: 10),
            child: Padding(
              padding: const EdgeInsets.all(0.0),
              child: DropdownButton<BankModel>(
                underline: Container(),
                value: controller.bankModel.value,
                icon: Icon(Icons
                    .arrow_drop_down), // Icon inside the dropdown button
                onChanged: (BankModel? newValue) {
                  for (var item in controller.bankList) {
                    if (item.bankName == newValue!.bankName!) {
                      controller.selectedBankId.value = item.id.toString();
                    }
                  }
                  print('bank id: ${controller.selectedBankId.value}');
                },
                items: controller.bankList
                    .map((BankModel model) {
                  return DropdownMenuItem<BankModel>(
                    value: model,
                    child: Container(
                      width: Get.width * .77,
                      child: ListTile(

                        title: Text(model.bankName ?? ''),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),


          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Card(
              elevation: 2,
              child: SizedBox(
                height: size.width * .25,
                width: size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0, top: 8),
                      child: Text(
                        "Bank Routing No".tr,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: size.width,
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        controller: controller.routingController,
                        autofocus: true,
                        validator: (input) => input!.isNotEmpty
                            ? "This field is required".tr
                            : null,
                        obscureText: false,
                        textAlign: TextAlign.start,
                        cursorColor: AppColors.themeAppColor,
                        decoration: InputDecoration(
                          hintText: "Enter Bank Routing No".tr,
                          hintStyle: const TextStyle(fontSize: 13),
                          focusColor: AppColors.themeAppColor,
                          border: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                          focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                          enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
