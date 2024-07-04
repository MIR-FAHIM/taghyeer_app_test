import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/recharge/controllers/recharge_controller.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class MinutePackageWidget extends GetWidget<RechargeController> {
  final _size = Get.size;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.minuteLoaded.isTrue) {
        return Column(
          children: List.generate(controller.minutePackage.length, (index) {
            return GestureDetector(
              onTap: () {
                controller.cashBackAmount.value = '';
                controller.cashBackPackageName.value = '';
                controller.amountController.value.text = controller.minutePackage[index].offerAmount!.toString();
                controller.amountOffer.value = controller.minutePackage[index];
                controller.getCommission();
              },
              child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 70,
                    width: _size.width,
                    decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 13.0, bottom: 6, left: 15, right: 10),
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
                                  'assets/recharge/min.png',
                                  height: 20,
                                  width: 20,
                                ),
                                SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  controller.minutePackage[index].package!,
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                  maxLines: 2,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 3,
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
                                      style: TextStyle(color: AppColors.homeTextColor3, fontSize: 14),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    controller.minutePackage[index].offerValidity!,
                                    style: TextStyle(color: AppColors.homeTextColor3, fontSize: 13),
                                  ),
                                ],
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    Text(
                                      '৳ ${controller.minutePackage[index].offerAmount}',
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
                        ],
                      ),
                    ),
                  )),
            );
          }),
        );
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
