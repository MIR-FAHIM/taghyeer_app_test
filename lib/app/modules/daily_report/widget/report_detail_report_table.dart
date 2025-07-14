import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/modules/daily_report/controllers/daily_report_controller.dart';
import 'package:paystation/app/services/auth_service.dart';

class DataTableWidget extends GetWidget<DailyReportController> {
  @override
  Widget build(BuildContext context) {
    final currentUser = Get.find<AuthService>().currentUser.value;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: constraints.maxWidth,
            ),
            child: Obx(() {
              if (controller.reportDetailTable.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      'No transactions found',
                      style: TextStyle(
                        fontSize: 16,
                        color: isDarkMode ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ),
                );
              }

              return Container(
                width: Get.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.grey[300]!,
                    width: 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: DataTable(
                    dividerThickness: 1,
                    columnSpacing: 12,
                    headingRowColor: MaterialStateProperty.resolveWith<Color>(
                          (states) => isDarkMode ? Colors.grey[850]! : Colors.grey[200]!,
                    ),
                    dataRowColor: MaterialStateProperty.resolveWith<Color>(
                          (states) {
                        if (states.contains(MaterialState.selected)) {
                          return Colors.blue.withOpacity(0.1);
                        }
                        return isDarkMode ? Colors.grey[800]! : Colors.white;
                      },
                    ),
                    columns: [
                      DataColumn(
                        label: Text(
                          'Date',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Particular',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Debit',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Credit',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Balance',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    ],
                    rows: controller.reportDetailTable.value!
                        .map(
                          (element) => DataRow(
                        cells: <DataCell>[
                          DataCell(
                            Text(
                              DateFormat('MMM dd, yyyy').format(element.tranTime!),
                              style: TextStyle(
                                fontSize: 13,
                                color: isDarkMode ? Colors.white70 : Colors.black87,
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 8.0),
                              width: Get.width * 0.3,
                              child: Text(
                                element.type,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isDarkMode ? Colors.white70 : Colors.black87,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              width: Get.width * 0.15,
                              child: currentUser.customerCode == element.sender.toString()
                                  ? Text(
                                element.amount.toString(),
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                                  : Text(
                                "..",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isDarkMode ? Colors.white70 : Colors.black54,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              width: Get.width * 0.15,
                              child: currentUser.customerCode == element.receiver.toString()
                                  ? Text(
                                element.amount.toString(),
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.green,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                                  : Text(
                                "..",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isDarkMode ? Colors.white70 : Colors.black54,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Text(
                              currentUser.customerCode == element.sender.toString()
                                  ? element.senderNewBalance.toString()
                                  : element.receiverNewBalance.toString(),
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                        .toList(),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
