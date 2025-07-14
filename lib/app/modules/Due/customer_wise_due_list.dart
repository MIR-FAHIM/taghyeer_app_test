import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/Due/customer_update_payment.dart';
import 'package:paystation/app/modules/Due/gas.dart';
import 'package:paystation/app/modules/Due/single_customer_due.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/common/Color.dart';
import 'package:get/get.dart';

class CustomerWiseDueList  extends GetView<DueDashboardController>{
  const CustomerWiseDueList({super.key});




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
            title: Text('Due according to customer'.tr),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 0, top: 30),
                          child: Text(
                            'Total Due'.tr,
                            style: TextStyle(
                                color: AppColors.homeTextColor3,
                                fontWeight: FontWeight.bold,
                                fontSize: 12),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 0, top: 3),
                          width: MediaQuery.of(context).size.width *
                              0.42,
                          decoration: BoxDecoration(
                            color: AppColors.SectionCardBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: Text(
                                controller.pendingDue.value,
                                style: TextStyle(
                                    color: AppColors.homeTextColor1,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 20, top: 30),
                          child: Text(
                            'Due Customer'.tr,
                            style: TextStyle(
                                color: AppColors.homeTextColor3,
                                fontWeight: FontWeight.bold,
                                fontSize: 12),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 20, top: 3),
                          width: MediaQuery.of(context).size.width *
                              0.42,
                          decoration: BoxDecoration(
                            color: AppColors.SectionCardBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: Text(
                                controller.customerListReport.value.length.toString(),
                                style: TextStyle(
                                    color: AppColors.homeTextColor1,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20),

                Container(
                    height: _size.height*.5,
                    width: _size.width,
                    child: Column(
                      children: [
                        //table heading
                        Container(
                          width: _size.width,
                          height: 50,
                          color: AppColors.SectionHighLightCardBg,
                          child: Row(
                            children: [
                              Padding(
                                padding:
                                const EdgeInsets.only(left: 15),
                                child: Container(
                                  width: _size.width * 0.66,
                                  // color: Colors.blue,
                                  child: Text(
                                    'By Customer'.tr,
                                    style: TextStyle(
                                        color: AppColors
                                            .homeTextColor1,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                ),
                              ),
                              Text(
                                'Due'.tr,
                                style: TextStyle(
                                    color: AppColors.homeTextColor1,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                        //table content

                        Container(
                          height: Get.height*.4,
                          child: ListView.builder(
                              itemCount: controller.customerListReport.value.length,
                              itemBuilder: (buildContext, index){
                                var data = controller.customerListReport.value[index];
                                return   Container(
                                  width: _size.width,
                                  height: 50,
                                  color: Colors.white,
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [

                                      InkWell(
                                        onTap: () {
                                          controller.singleCustomerDue(data.customerId.toString());
                                        },
                                        child: Container(
                                          width: _size.width * 0.65,
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceBetween,
                                            children: [
                                              Padding(
                                                padding:
                                                const EdgeInsets.only(
                                                    left: 15),
                                                child: Container(
                                                  width: _size.width * 0.45,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .center,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: [
                                                      Text(
                                                        data.customerName!,
                                                        style: TextStyle(
                                                            color: AppColors
                                                                .homeTextColor1,
                                                            fontSize: 14),
                                                      ),
                                                      Text(
                                                        data.customerMobile!,
                                                        style: TextStyle(
                                                            color: AppColors
                                                                .homeTextColor3,
                                                            fontSize: 11),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                const EdgeInsets.only(
                                                    right: 10),
                                                child: Text(
                                                  data.totalPending,
                                                  style: TextStyle(
                                                      color: AppColors
                                                          .homeTextColor1,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                        const EdgeInsets.only(right: 0),
                                        child: InkWell(
                                          onTap: () {
                                            Get.to(CustomerPaymentUpdate());
                                          },
                                          child: Container(
                                            height: 15,
                                            width: _size.width * 0.14,
                                            // color: Colors.blue,
                                            child: Image.asset(
                                              'assets/icons/edit_icon.png',
                                              height: 15,
                                              width: 15,
                                              color:
                                              AppColors.homeTextColor1,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                        ),



                      ],
                    )),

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
