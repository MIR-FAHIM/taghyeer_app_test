import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/bank_information/widgets/bank.dart';
import 'package:paystation/app/modules/bank_information/widgets/mobile_bank.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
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
            backgroundColor: AppColors.themeAppColor,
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
                  DefaultTabController(
                      length: 2,
                      child: SafeArea(
                        child: Container(
                          color: AppColors.backgroundColor,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: TabBar(
                                        onTap: (i) {
                                          if (i == 0) {
                                            controller.paymentMethod.value =
                                                "Bank";

                                            controller.selectedBankId.value =
                                                '';
                                            controller.selectedBankId
                                                .update((val) {});

                                            controller.bankAccountController
                                                .value.text = '';
                                            controller.accountNoController.value
                                                .text = '';
                                            controller.routingController.text =
                                                '';
                                          } else {
                                            controller.paymentMethod.value =
                                                "Mobile Banking";

                                            controller.selectedBankId.value =
                                                '';
                                            controller.selectedBankId
                                                .update((val) {});

                                            controller.bankAccountController
                                                .value.text = '';
                                            controller.accountNoController.value
                                                .text = '';
                                            controller.routingController.text =
                                                '';
                                          }
                                        },
                                        indicatorColor: AppColors.themeAppColor,
                                        labelColor: Colors.black,
                                        unselectedLabelColor: Colors.black,
                                        isScrollable: true,
                                        labelStyle: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600),
                                        unselectedLabelStyle: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400),
                                        tabs: [
                                          Tab(
                                            text: 'Bank',
                                          ),
                                          Tab(
                                            text: 'Mobile Banking',
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Expanded(child: Container())
                                  ],
                                ),
                              ),
                              Container(
                                height: Get.height * .67,
                                child: TabBarView(children: [
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.0),
                                    child: BankWidget(),
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.0),
                                    child: MobileBankingWidget(),
                                  ),
                                ]),
                              ),
                            ],
                          ),
                        ),
                      )),
                  SizedBox(
                    height: 20,
                  ),
                  BlockButtonWidget(
                    onPressed: () {
                      if (controller.paymentMethod.value == 'Mobile Banking') {
                        if (controller.selectedBankId.value != '') {
                          Get.toNamed(Routes.MOBILE_BANK_INFORMATION);
                        } else {
                          Get.showSnackbar(Ui.ErrorSnackBar(
                              message: 'Please Select a Mobile Bank'.tr,
                              title: 'Error'.tr));
                        }
                      } else {
                        controller.buildSuccessDialogForAddAccount();
                      }
                    },
                    color: AppColors.themeAppColor,
                    text: Text(
                      "Next".tr,
                      style: Get.textTheme.bodyMedium!
                          .merge(TextStyle(color: Colors.white)),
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
