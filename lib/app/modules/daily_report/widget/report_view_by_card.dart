import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/modules/daily_report/controllers/daily_report_controller.dart';
import 'package:paystation/app/services/auth_service.dart';

class DataCardWidget extends GetWidget<DailyReportController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return ListView.builder(
        itemCount: controller.reportDetailTable.value?.length ?? 0,
        itemBuilder: (context, index) {
          final element = controller.reportDetailTable.value![index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Date: ${DateFormat('yMMMMd').format(element.tranTime!)}',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Particular: ${element.type}',
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Debit:',
                        style: TextStyle(fontSize: 14),
                      ),
                      Text(
                        Get.find<AuthService>()
                            .currentUser
                            .value
                            .customerCode ==
                            element.sender.toString()
                            ? element.amount.toString()
                            : '..',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Credit:',
                        style: TextStyle(fontSize: 14),
                      ),
                      Text(
                        Get.find<AuthService>()
                            .currentUser
                            .value
                            .customerCode ==
                            element.receiver.toString()
                            ? element.amount.toString()
                            : '..',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Balance:',
                        style: TextStyle(fontSize: 14),
                      ),
                      Text(
                        Get.find<AuthService>()
                            .currentUser
                            .value
                            .customerCode ==
                            element.sender.toString()
                            ? element.senderNewBalance.toString()
                            : element.receiverNewBalance.toString(),
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
