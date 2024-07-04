import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/recharge/controllers/recharge_controller.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class BundlePackageWidget extends GetWidget<RechargeController> {
  final _size = Get.size;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.bundleLoaded.isTrue) {
        return SingleChildScrollView(
          child: Column(
            children: List.generate(controller.bundlePackage.length, (index) {
              return GestureDetector(
                onTap: () {
                  controller.cashBackAmount.value = '';
                  controller.cashBackPackageName.value = '';
                  controller.amountController.value.text = controller.bundlePackage[index].offerAmount!.toString();
                  controller.amountOffer.value = controller.bundlePackage[index];

                  controller.getCommission();
                  // Get.toNamed(Routes.RECHARGEPIN);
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
                                    'assets/recharge/cash.png',
                                    height: 20,
                                    width: 20,
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Expanded(
                                    child: Text(
                                      controller.bundlePackage[index].package!,
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                      maxLines: 2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 3,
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
                                      controller.bundlePackage[index].offerValidity!,
                                      style: TextStyle(color: AppColors.homeTextColor3, fontSize: 12),
                                    ),
                                  ],
                                ),
                                Container(
                                  child: Row(
                                    children: [
                                      Text(
                                        '৳ ${controller.bundlePackage[index].offerAmount}',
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
          ),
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
