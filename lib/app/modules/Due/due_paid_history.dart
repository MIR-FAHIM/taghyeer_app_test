import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/Due/customer_update_payment.dart';
import 'package:paystation/app/modules/Due/gas.dart';
import 'package:paystation/app/modules/Due/single_customer_due.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/common/Color.dart';
import 'package:get/get.dart';

class DuePaidHistory  extends GetView<DueDashboardController>{
  const DuePaidHistory({super.key});




  @override
  Widget build(BuildContext context) {
    final _size = Get.size;
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,
            centerTitle: true,
            title: Text('Paid Due of ${controller.customerDueListPaid.value[0].customerName}'.tr),
            elevation: 0,
          ),
        ),
        body: Container(
          width: _size.width,
          height: _size.height,
          // margin: EdgeInsets.all(20),
          // decoration: Ui.getBoxDecoration(color: Colors.white),
          child: SingleChildScrollView(
            child: Column(
              children: [


                Container(
                  height: Get.height*.9,
                  child: ListView.builder(
                      itemCount: controller.customerDueListPaid.value.length,
                      itemBuilder: (buildContext, index){
                        var data = controller.customerDueListPaid.value[index];
                        return  Card(
                          child: ListTile(
                            title: Text(data.customerName),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Amount: ${data.amount}'),
                                Text('Status: ${data.status}'),
                              ],
                            ),
                          ),
                        );
                      }),
                ),

                //Total

                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 2,
                  color: Colors.grey,
                ),
                lineGap(),
                SizedBox(height: 30),
                Container(
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                            10, 0, 15, 10),
                        child: Row(
                          children: [
                            Icon(
                              Icons.payment,
                              color: AppColors.primaryColor,
                              size: 15,
                            ),
                            IconGap(),
                            Text('Total due'.tr + ' : ',
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context)
                                        .primaryColor)),
                            Text(controller.pendingDue.value,
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),



              ],
            ),
          ),
        ));
  }

  SizedBox lineGap() {
    return SizedBox(
      height: 10,
    );
  }

  SizedBox IconGap() {
    return SizedBox(
      width: 4,
    );
  }
}
