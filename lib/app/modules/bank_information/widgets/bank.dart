import 'package:cached_network_image/cached_network_image.dart';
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
            width: Get.width * .9,
            decoration: Ui.getBoxDecoration(
              color: AppColors.primaryLightColor.withOpacity(.9),
              radius: 15,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButton<BankModel>(
                underline: Container(),
                value: controller.bankModel.value,  // Ensure this is being set correctly
                icon: Icon(
                  Icons.arrow_drop_down,
                  color: AppColors.primaryColor,
                  size: 30, // Adjust icon size for better visibility
                ),
                isExpanded: true,  // Ensures that the dropdown takes up full width
                onChanged: (BankModel? newValue) {
                  if (newValue != null) {
                    controller.bankModel.value = newValue;  // Update the selected bank model

                    // Update the selectedBankId based on the selected bank
                    controller.selectedBankId.value = newValue.id.toString();

                    // Optionally, print for debugging
                    print('Selected Bank ID: ${controller.selectedBankId.value}');

                  }
                },
                items: controller.bankList.map((BankModel model) {
                  return DropdownMenuItem<BankModel>(
                    value: model,
                    child: Container(
                      width: Get.width * .9,
                      height: Get.height * .1,
                      padding: EdgeInsets.symmetric(vertical: 5), // Add vertical padding
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),  // Rounded corners for dropdown items
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: Offset(0, 2), // Shadow position
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          CachedNetworkImage(
                            height: 60,
                            width: 60,
                            imageUrl: model.logo ?? '',
                            imageBuilder: (context, imageProvider) => Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: imageProvider,
                                  fit: BoxFit.fill,
                                ),
                                borderRadius: BorderRadius.circular(8), // Rounded logo
                              ),
                            ),
                            placeholder: (context, url) => const Padding(
                              padding: EdgeInsets.all(5.0),
                              child: Image(
                                image: AssetImage('assets/Logo.png'),
                              ),
                            ),
                            errorWidget: (context, url, error) => const Padding(
                              padding: EdgeInsets.all(5.0),
                              child: Image(
                                image: AssetImage('assets/Logo.png'),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: Get.width * .6,
                            child: Text(
                              maxLines: 2,
                              model.bankName ?? '',
                              style: TextStyle(
                                fontWeight: FontWeight.w600, // Bold font for bank name
                                fontSize: 12,  // Font size for the title
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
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
