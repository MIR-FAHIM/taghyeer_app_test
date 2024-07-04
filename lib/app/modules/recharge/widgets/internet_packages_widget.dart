import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/recharge/controllers/recharge_controller.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class InternetPackageWidget extends GetWidget<RechargeController> {
  final _size = Get.size;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.internetLoaded.isTrue) {
        return SingleChildScrollView(
            child: Column(
          children: List.generate(controller.internetPackage.length, (index) {
            return GestureDetector(
              onTap: () {
                controller.cashBackAmount.value = '';
                controller.cashBackPackageName.value = '';
                controller.amountController.value.text = controller.internetPackage[index].offerAmount!.toString();
                controller.amountOffer.value = controller.internetPackage[index];
                controller.getCommission();
                // if (controller.rechargeNumber.value.length == 11) {
                //   Get.toNamed(Routes.RECHARGEPIN);
                // } else {
                //   Get.showSnackbar(Ui.ErrorSnackBar(
                //       message: 'Please provide valid phone number'.tr,
                //       title: 'Error'.tr));
                // }
              },
              child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 75,
                    width: _size.width,
                    decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 13.0, bottom: 6, left: 15, right: 10),
                      child: SingleChildScrollView(
                        child: Column(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: _size.width,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    'assets/recharge/world.png',
                                    height: 15,
                                    width: 15,
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Expanded(
                                      child: Text(
                                    controller.internetPackage[index].package!,
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                    maxLines: 2,
                                  )),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2, left: 22),
                                      child: Text(
                                        'Expiration:'.tr,
                                        style: TextStyle(color: AppColors.homeTextColor3, fontSize: 12),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Text(
                                      controller.internetPackage[index].offerValidity!,
                                      style: TextStyle(color: AppColors.homeTextColor3, fontSize: 12),
                                    ),
                                  ],
                                ),
                                Container(
                                  child: Row(
                                    children: [
                                      Text(
                                        '৳ ${controller.internetPackage[index].offerAmount!}',
                                        style: TextStyle(color: AppColors.primaryColor, fontSize: 16, fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        width: 4,
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios,
                                        color: AppColors.themeAppColor,
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )),
            );
          }),
        ));
      } else {
        return Container(
          height: _size.width,
          child: Center(
            child: Ui.customLoader(),
          ),
        );
      }
    });
  }
}
