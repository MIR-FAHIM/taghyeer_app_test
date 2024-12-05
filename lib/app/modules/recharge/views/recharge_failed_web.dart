import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/home/controllers/home_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/Color.dart';

import '../controllers/recharge_controller.dart';

class RechargeFailedGatewayView extends GetView<RechargeController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    var status_code = Get.arguments['status_code'];
    var result = Get.arguments['result'];
    var message = Get.arguments['message'];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.themeAppColor,
          centerTitle: true,
          title: Text('Mobile Recharge'.tr),
          elevation: 0,
          // leading: IconButton(
          //   icon: Icon(Icons.arrow_back_ios),
          //   onPressed: () => Get.back(),
          // ),
          // actions: [
          //   IconButton(
          //       onPressed: () {},
          //       icon: Icon(
          //         CupertinoIcons.bell,
          //         color: Colors.white70,
          //       )),
          // ]
        ),
      ),
      body: Obx(() {
        return Stack(
          children: [
            Container(
              height: Get.size.height,
              width: Get.size.width,
            ),
            Positioned(
              top: Get.size.width / 3,
              bottom: Get.size.width / 3,
              left: 20,
              right: 20,
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Container(
                    //   width: Get.width,
                    //   color: Colors.blue,
                    //   child: Center(
                    //     child: Text(
                    //       'Your application has been accepted, please wait..'.tr,
                    //       style:
                    //           TextStyle(fontSize: 24, color: AppColors.themeAppColor),
                    //     ),
                    //   ),
                    // ),
                    Center(
                      child: Text(
                        "Mobile Recharge Failed.",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Center(
                      child: Text(
                        message,
                        style: TextStyle(
                            fontSize: 22, color: AppColors.redTextColor),
                      ),
                    ),

                    SizedBox(
                      height: 15,
                    ),
                    Center(
                      child: Text(
                        "Balace added in your account, you can try again with your balance.",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Center(
                      child: Text(
                        "Your New Balance is ${double.parse(Get.find<HomeController>().balance.value.toString())} tk.",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      height: 25,
                    ),
                    BlockButtonWidget(
                      onPressed: () {
                        controller.tryRechargeAgain(
                          amount: Get.arguments['amount'],
                          simOperatorr: Get.arguments['simOperator'],
                          number: Get.arguments['number'],
                          numberType: Get.arguments['number_type'],
                        );
                      },
                      color: AppColors.themeAppColor,
                      text: Text(
                        "Try Again with your balance".tr,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ).paddingSymmetric(vertical: 40, horizontal: 30),
                  ],
                ),
              ),
            )
          ],
        );
      }),
    );
  }
}
