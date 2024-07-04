import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/withdraw_history_controller.dart';

class WithdrawHistoryView extends GetView<WithdrawHistoryController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:  AppColors.themeAppColor,
        title: Text('Withdraw History'.tr),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.withdrawReportLoaded.isTrue) {
          return controller.withdrawReport.value.data != null
              ? Column(
                  children: List.generate(controller.withdrawReport.value.data!.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Card(
                        elevation: 5,
                        child: Container(
                          height: size.width * 0.23,
                          width: size.width,
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              controller.withdrawReport.value.data![index].bankName!,
                                              style: const TextStyle(
                                                fontSize: 14,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            Text(
                                              controller.withdrawReport.value.data![index].accNo!,
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            Text(
                                              controller.withdrawReport.value.data![index].bankType == 1 ? 'Bank' : 'Mobile Bank',
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '৳ ${controller.withdrawReport.value.data![index].amount!}',
                                          style:  TextStyle(
                                            fontSize: 18,
                                            color:  AppColors.themeAppColor,
                                          ),
                                        ),
                                        Text(
                                          controller.withdrawReport.value.data![index].status!,
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: controller.withdrawReport.value.data![index].status!.toLowerCase() == 'success'
                                                ? Colors.green
                                                : Colors.deepOrange,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          '${DateFormat.yMMMd().format(DateTime.parse(controller.withdrawReport.value.data![index].trxTime!))} ${DateFormat.jm().format(DateTime.parse(controller.withdrawReport.value.data![index].trxTime!))}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                )
              : Wrap();
        } else {
          return SizedBox(
            height: Get.size.width,
            child: Center(
              child: Ui.customLoader(),
            ),
          );
        }
      }),
    );
  }
}
