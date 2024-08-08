import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:paystation/app/modules/daily_report/controllers/daily_report_controller.dart';
import 'package:paystation/app/services/auth_service.dart';

class DataTableWidget extends GetWidget<DailyReportController> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Obx(() {
        return Container(
          width: Get.width,
          child: DataTable(
            dividerThickness: 1,
            columnSpacing: 6,
            columns: [
              DataColumn(label: Text('Date')),
              DataColumn(label: Text('Particular')),
              DataColumn(label: Text('Debit')),
              DataColumn(label: Text('Credit')),
              DataColumn(label: Text('Balance')),
            ],
            rows: controller.reportDetailTable
                .value! // Loops through dataColumnText, each iteration assigning the value to element
                .map(
                  ((element) => DataRow(
                        color: MaterialStateProperty.resolveWith<Color?>(
                            (Set<MaterialState> states) {
                          // Set color based on selected state
                          if (states.contains(MaterialState.selected)) {
                            return Colors.blue
                                .withOpacity(0.5); // Color when selected
                          }
                          return Colors.green
                              .withOpacity(.1); // Use default color
                        }),
                        cells: <DataCell>[
                          DataCell(
                            Text(
                              DateFormat('yMMMMd').format(element.tranTime!),
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                          DataCell(Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 8.0,
                                horizontal: 0.0), // Add padding to Service cell

                            width: Get.width *
                                0.3, // Adjust width to give more space to Service
                            child: Text(element!.type,
                                style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          )),
                          DataCell(Container(
                            width: Get.width * 0.15,
                            child: Get.find<AuthService>()
                                        .currentUser
                                        .value
                                        .customerCode ==
                                    element.sender.toString()
                                ? Text(element.amount.toString(),
                                    style: TextStyle(
                                        fontWeight: FontWeight.normal,
                                        color: Colors.redAccent))
                                : Text("..",
                                    style: TextStyle(
                                        fontWeight: FontWeight.normal)),
                          )),
                          DataCell(Container(
                            width: Get.width * 0.15,
                            child: Get.find<AuthService>()
                                        .currentUser
                                        .value
                                        .customerCode ==
                                    element.receiver.toString()
                                ? Text(element.amount.toString(),
                                    style: TextStyle(
                                        fontWeight: FontWeight.normal,
                                        color: Colors.green))
                                : Text("..",
                                    style: TextStyle(
                                        fontWeight: FontWeight.normal)),
                          )),
                          DataCell(Get.find<AuthService>()
                                      .currentUser
                                      .value
                                      .customerCode ==
                                  element.sender.toString()
                              ? Text(element.senderNewBalance.toString(),
                                  style: TextStyle(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.blue))
                              : Text(element.receiverNewBalance.toString(),
                                  style: TextStyle(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.blue))),
                        ],
                      )),
                )
                .toList(),
          ),
        );
      }),
    );
  }
}
