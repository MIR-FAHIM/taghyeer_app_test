import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/inbox/controllers/inbox_controller.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';

class TransactionWidget extends GetWidget<InboxController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.transactionLoaded.isTrue && controller.transactionReportLoaded.isTrue) {
        return Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        controller.selectedType.value = 0;
                        controller.getTransactionReport(type: '0', fromInbox: true);
                      },
                      child: Container(
                        width: Get.size.width * .18,
                        decoration: Ui.getBoxDecoration(
                          color: controller.selectedType.value == 0 ?  AppColors.themeAppColor : Colors.white,
                          radius: 8,
                        ),
                        child: Center(
                            child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'All'.tr,
                            style: TextStyle(
                              color: controller.selectedType.value == 0 ? Colors.white : Colors.black,
                            ),
                          ),
                        )),
                      ),
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Row(
                      children: List.generate(controller.transactionType.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            controller.selectedType.value = controller.transactionType[index].id!;
                            controller.getTransactionReport(type: controller.selectedType.value.toString(), fromInbox: true);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5.0),
                            child: Container(
                              width: Get.size.width * .45,
                              decoration: Ui.getBoxDecoration(
                                color: controller.selectedType.value == controller.transactionType[index].id! ? AppColors.themeAppColor : Colors.white,
                                radius: 8,
                              ),
                              child: Center(
                                  child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  controller.transactionType[index].type!,
                                  style: TextStyle(
                                    color: controller.selectedType.value == controller.transactionType[index].id! ? Colors.white : Colors.black,
                                  ),
                                ),
                              )),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            controller.inboxTransactionData.value.data != null && controller.inboxTransactionData.value.data!.isNotEmpty
                ? Column(
                    children: List.generate(controller.inboxTransactionData.value.data!.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Container(
                          decoration: Ui.getBoxDecoration(color: Colors.white, radius: 8),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12, left: 8, bottom: 12, right: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          controller.inboxTransactionData.value.data![index].trxName!,
                                          style: TextStyle(color: AppColors.homeTextColor1, fontWeight: FontWeight.bold, fontSize: 14),
                                        ),
                                        SizedBox(width: 5),
                                      ],
                                    ),
                                    Text(
                                      controller.inboxTransactionData.value.data![index].trxTime!,
                                      style: TextStyle(color: AppColors.homeTextColor3, fontSize: 10),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Trx ID : ${controller.inboxTransactionData.value.data![index].trxId}',
                                      style: TextStyle(color: AppColors.homeTextColor3, fontSize: 11),
                                    ),
                                    Text(
                                      '৳ ${controller.inboxTransactionData.value.data![index].amount!}',
                                      style: TextStyle(color: AppColors.homeTextColor1, fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                  ],
                                ),
                                Text(
                                  'Invoice No. : ${controller.inboxTransactionData.value.data![index].invoiceNumber}',
                                  style: TextStyle(color: AppColors.homeTextColor3, fontSize: 11),
                                ),
                                Text(
                                  'Payment Method : ${controller.inboxTransactionData.value.data![index].paymentMethod}',
                                  style: TextStyle(color: AppColors.homeTextColor3, fontSize: 11),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  )
                : Center(
                    child: Ui.noDataFound(),
                  )
          ],
        );
      } else {
        return SizedBox(
            height: size.width,
            width: size.width,
            child: Center(
              child: Ui.customLoader(),
            ));
      }
    });
  }
}
