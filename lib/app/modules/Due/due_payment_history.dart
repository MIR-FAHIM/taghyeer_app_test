import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/Due/customer_update_payment.dart';
import 'package:paystation/app/modules/Due/gas.dart';
import 'package:paystation/app/modules/Due/single_customer_due.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/common/Color.dart';
import 'package:get/get.dart';

class DuePaymentHistory  extends GetView<DueDashboardController>{
  const DuePaymentHistory({super.key});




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
            title: Text('Due Payment History'.tr),
            elevation: 0,
          ),
        ),
        body: Obx(
           () {
            return Container(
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
                    itemCount: controller.duePaymentHistoryList.length,
                    itemBuilder: (context, index){
                      var data = controller.duePaymentHistoryList[index];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(data.dueId.toString()),
                          ),
                          title: Text('Name:${data.dueCustomerName.toString()}'),
                          subtitle:data.paidAmount == null ?Text('No Amount paid on this due yet'): Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Paid Amount:${data.paidAmount.toString()}'),
                              Text('Remain Amount:${data.remainingAmount.toString()}'),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                )
                  ],
                ),
              ),
            );
          }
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
