import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/bank_information/controllers/bank_information_controller.dart';
import 'package:paystation/app/modules/bank_information/widgets/bank.dart';
import 'package:paystation/app/modules/bank_information/widgets/mobile_bank.dart';
import 'package:paystation/app/modules/benificiary/controller/benificiary_controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class AddBenificiary extends GetView<BenificiaryController> {
  final TextEditingController numberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Obx(() {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),

                // Input field
                TextField(
                  controller: numberController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Enter Number",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                // Search Button
                BlockButtonWidget(
                  onPressed: () {
                    final enteredNumber = numberController.text.trim();
                    if (enteredNumber.isNotEmpty) {
                      controller.getBenificiaryInfoController(enteredNumber);
                    } else {
                      Get.snackbar("Error", "Please enter a number",
                          backgroundColor: Colors.redAccent,
                          colorText: Colors.white);
                    }
                  },
                  color: AppColors.primaryColor,
                  text: Text("Search", style: TextStyle(color: Colors.white)),
                ),

                const SizedBox(height: 20),
                controller.benificiaryInfoLoaded.value
                    ? Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        margin: const EdgeInsets.only(top: 20),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              infoRow(
                                  "Account Number",
                                  controller
                                      .benificiaryInfoMap.value['acc_no']),
                              infoRow(
                                  "Customer Name",
                                  controller.benificiaryInfoMap
                                      .value['customer_name']),
                              infoRow(
                                  "Outlet Name",
                                  controller
                                      .benificiaryInfoMap.value['outlet_name']),
                              infoRow(
                                  "Mobile No",
                                 controller.maskMobile(controller
                                     .benificiaryInfoMap.value['mobile_no']),
                                  ),
                              infoRow(
                                  "Personal Mobile",
                                controller.maskMobile( controller.benificiaryInfoMap
                                    .value['personal_mobile'])),

                              BlockButtonWidget(
                                onPressed: () {
                                  controller.addBenificiaryInfoController(
                                      controller
                                          .benificiaryInfoMap.value['acc_no']);
                                },
                                color: AppColors.themeAppColor,
                                text: Text(
                                  "Add Benificiary".tr,
                                  style: Get.textTheme.bodyMedium!.merge(
                                      const TextStyle(color: Colors.white)),
                                ),
                              ).paddingSymmetric(vertical: 10, horizontal: 20),
                            ],
                          ),
                        ),
                      )
                    : Container()
                // Add other widgets below as needed
              ],
            ),
          );
        }));
  }

  Widget infoRow(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              flex: 2,
              child: Text("$title:",
                  style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(
              flex: 3,
              child: Text(value ?? "-",
                  style: TextStyle(color: Colors.grey[800]))),
        ],
      ),
    );
  }
}
