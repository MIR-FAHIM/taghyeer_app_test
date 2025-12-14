import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/common/Color.dart';
import '../controllers/transaction_history_controller.dart';

class PgwTransactionHistoryView extends GetView<TransactionHistoryController> {
  final _size = Get.size;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.themeAppColor,
        title: Text('Gateway Payment History'.tr),
        centerTitle: true,
      ),
      body: Obx(() {
        return SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: controller.isLoad.value == true
              ? Container(
            height: Get.height*.5,
                child: Center(
                  child: CircularProgressIndicator(
                              color: Colors.blue,
                            ),
                ),
              )
              : Column(
                  children: [


                    controller.pgwHis.value.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.only(top: 50),
                            child: Center(
                              child: Text(
                                'No transactions found'.tr,
                                style:
                                    TextStyle(fontSize: 16, color: Colors.grey),
                              ),
                            ),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: controller.pgwHis.length,
                            itemBuilder: (context, index) {
                              final item = controller.pgwHis[index];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Card(
                                  elevation: 4,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Icon / Avatar
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade100,
                                            borderRadius:
                                                BorderRadius.circular(50),
                                          ),
                                          padding: const EdgeInsets.all(10),
                                          child: Icon(
                                            Icons.payment_rounded,
                                            color: AppColors.themeAppColor,
                                            size: 30,
                                          ),
                                        ),
                                        SizedBox(width: 10),

                                        // Transaction Details
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // Text(
                                              //   "Invoice: ${item.invoiceNumber}",
                                              //   style: TextStyle(
                                              //     fontWeight: FontWeight.bold,
                                              //     fontSize: 16,
                                              //     color: AppColors.themeAppColor,
                                              //   ),
                                              // ),
                                              // SizedBox(height: 4),
                                              Text(
                                                "Transaction ID: ${item.trxId}",
                                                style: TextStyle(fontSize: 13),
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                "Payment Method: ${item.paymentMethod}",
                                                style: TextStyle(fontSize: 13),
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                "Status: ${item.trxStatus}",
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  color: item.trxStatus
                                                              .toLowerCase() ==
                                                          "success"
                                                      ? Colors.green
                                                      : Colors.red,
                                                ),
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                "Date: ${DateFormat('dd MMM yyyy, hh:mm a').format(item.orderDateTime)}",
                                                style: TextStyle(fontSize: 12),
                                              ),
                                            ],
                                          ),
                                        ),

                                        // Amount
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              "৳ ${item.paymentAmount}",
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                color: AppColors.themeAppColor,
                                              ),
                                            ),
                                            SizedBox(height: 4),
                                            Text(
                                              item.payerMobileNo,
                                              style: TextStyle(fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ],
                ),
        );
      }),
    );
  }
}
