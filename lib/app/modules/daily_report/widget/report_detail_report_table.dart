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
      child: Container(
        width: Get.width,
        child: DataTable(
          columnSpacing: 6,
          columns: [
            DataColumn(label: Text('Date')),
            DataColumn(label: Text('Particular')),
            DataColumn(label: Text('Debit')),
            DataColumn(label: Text('Credit')),
            DataColumn(label: Text('Balance')),
          ],
          rows:
          controller.reportDetailTable.value! // Loops through dataColumnText, each iteration assigning the value to element
              .map(
            ((element) => DataRow(
              color: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                // Set color based on selected state
                if (states.contains(MaterialState.selected)) {
                  return Colors.blue.withOpacity(0.5); // Color when selected
                }
                return Colors.green.withOpacity(.1); // Use default color
              }),
              cells: <DataCell>[
                DataCell(
                    Container(

                  width: Get.width * 0.15,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                       Text("${DateFormat.jm().format(element.tranTime)}", style: TextStyle(fontWeight: FontWeight.normal, fontSize: 12),),
                       Text("${DateFormat.yMMMd().format(element.tranTime)}",style: TextStyle(fontWeight: FontWeight.normal,fontSize: 12)),
                    ],
                  ),
                )),
                DataCell(
                    Container(
                  padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 0.0), // Add padding to Service cell

                  width: Get.width * 0.3, // Adjust width to give more space to Service
                  child: Text(element!.type,style: TextStyle(fontWeight: FontWeight.normal)),
                )),
                DataCell(Container(

                  width: Get.width * 0.15,
                  child:Get.find<AuthService>().currentUser.value.customerCode == element.sender.toString()?

                  Text(element.amount.toString(),style: TextStyle(fontWeight: FontWeight.normal)):
                  Text("0.00",style: TextStyle(fontWeight: FontWeight.normal)),
                )),
                DataCell(Container(

                  width: Get.width * 0.15,
                  child:Get.find<AuthService>().currentUser.value.customerCode == element.receiver.toString()
                      ? Text(element.amount.toString(),style: TextStyle(fontWeight: FontWeight.normal))
                      : Text("0.0",style: TextStyle(fontWeight: FontWeight.normal)),
                )),
                DataCell( Get.find<AuthService>().currentUser.value.customerCode == element.sender.toString()
                    ? Text(element.senderNewBalance.toString(),style: TextStyle(fontWeight: FontWeight.normal))
                :Text(element.receiverNewBalance.toString(),style: TextStyle(fontWeight: FontWeight.normal))),
              ],
            )
            ),
          )
              .toList(),
        ),
      ),
    );
  }
}