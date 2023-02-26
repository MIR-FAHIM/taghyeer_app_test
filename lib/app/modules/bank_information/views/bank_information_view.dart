import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/bank_information/widgets/bank.dart';
import 'package:paystation/app/modules/bank_information/widgets/mobile_bank.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/drop_down_search_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/modules/global_widgets/text_field_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/bank_information_controller.dart';

class BankInformationView extends GetView<BankInformationController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        endDrawer: MainDrawerWidget(),
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: Color(0xFF652981),
            centerTitle: true,
            title: Text('Bank Information'.tr),
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios),
              onPressed: () => Get.back(),
            ),
            elevation: 0,
            actions: [
              IconButton(
                  onPressed: () {
                    Get.toNamed(Routes.Notification_View);
                  },
                  icon: Icon(
                    CupertinoIcons.bell,
                    color: Colors.white70,
                  )),
              // IconButton(
              //     onPressed: () => {Scaffold.of(context).openEndDrawer()},
              //     icon: Icon(
              //       Icons.menu,
              //       color: Colors.white70,
              //     )),
            ],
          ),
        ),
        body: Obx(() {
          if (controller.bankListLoaded.isTrue) {
            return SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropDownWidget(
                    labelText: "Provide Bank Information".tr,
                    hintText: "Bank".tr,
                    items: ['Bank', 'Mobile Banking'],
                    onChanged: (input) {
                      controller.paymentMethod.value = input;

                      controller.selectedBankId.value = '';
                      controller.selectedBankId.update((val) {});

                      controller.bankAccountController.text = '';
                      controller.accountNoController.text = '';
                      controller.routingController.text = '';
                    },
                    iconData: null,
                  ),
                  controller.paymentMethod.value == 'Bank' ? BankWidget() : MobileBankingWidget(),
                  SizedBox(
                    height: 20,
                  ),
                  BlockButtonWidget(
                    onPressed: () {
                      if (controller.paymentMethod.value == 'Mobile Banking') {
                        if (controller.selectedBankId.value != '') {
                          Get.toNamed(Routes.MOBILE_BANK_INFORMATION);
                        } else {
                          Get.showSnackbar(Ui.ErrorSnackBar(message: 'Please Select a Mobile Bank'.tr, title: 'Error'.tr));
                        }
                      } else {
                        controller.saveBankDetails();
                      }
                    },
                    color: const Color(0xFF652981),
                    text: Text(
                      "Next".tr,
                      style: Get.textTheme.headline6!.merge(TextStyle(color: Colors.white)),
                    ),
                  ).paddingSymmetric(vertical: 10, horizontal: 20),
                ],
              ),
            );
          } else {
            return Container(
              height: Get.size.height,
              child: Center(
                child: Ui.customLoader(),
              ),
            );
          }
        }));
  }
}
