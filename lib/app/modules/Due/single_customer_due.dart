import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:get/get.dart';

class SingleCustomerDue extends GetView<DueDashboardController> {
  const SingleCustomerDue({Key? key}) : super(key: key);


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
            title: Text('Customer Due'.tr),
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
                    SizedBox(
                      height: _size.height * 0.05,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 15, top: 10),
                          child: Container(
                            width: _size.width * 0.55,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.customerDueList.value[0].customerName,
                                  style: TextStyle(
                                      color: AppColors.homeTextColor1,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                Text(
                                  controller.customerDueList.value[0].customerMobile,
                                  style: TextStyle(
                                      color: AppColors.homeTextColor3,
                                      fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ),
                        controller.customerDueListPaid.value.isNotEmpty?    BlockButtonWidget(
                          width: Get.width * .3,
                          onPressed: () {
                            Get.toNamed(Routes.PAIDDUEHISTORY);
                          },
                          color: AppColors.themeAppColor,
                          text: Text(
                            "See Paid Due".tr,
                            style: Get.textTheme.bodyMedium!
                                .merge(const TextStyle(
                                color: Colors.white,
                                fontSize: 12)),
                          ),
                        ).paddingSymmetric(
                            vertical: 5, horizontal: 10) :Container(),


                      ],
                    ),
                    SizedBox(height: 30),

                    Container(
                        height: _size.height * 0.5,
                        width: _size.width,
                        child: Column(
                          children: [
                            //table heading
                            Container(
                              width: _size.width,
                              height: 50,
                              color: AppColors.SectionHighLightCardBg,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                children: [
                                  SizedBox(width: Get.width*.1),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 15),
                                    child: Text(
                                      'date'.tr,
                                      style: TextStyle(
                                          color: AppColors.homeTextColor1,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'Reason'.tr,
                                    style: TextStyle(
                                        color: AppColors.homeTextColor1,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 15),
                                    child: Text(
                                      'quantity'.tr,
                                      style: TextStyle(
                                          color: AppColors.homeTextColor1,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            //table content

                            Container(
                              height: Get.height*.4,
                              child: ListView.builder(
                                itemCount: controller.customerDueList.value.length,
                                  itemBuilder: (context, index){
                                  var data = controller.customerDueList.value[index];
                                  return   Obx(
                                    () {
                                      return Container(
                                        width: _size.width,
                                        height: 50,
                                        color: Colors.white,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [

                                            SizedBox(
                                              width:50,
                                              height:50,
                                              child: Checkbox(
                                                value: controller.selectedDueListIDModel.contains(data),
                                                onChanged: (bool? value) {
                                                  controller.toggleDueSelection(data);
                                                },

                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(left: 15),
                                              child: Text(
                                                DateFormat('dd-MM-yyyy').format(data.createdAt),
                                                style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize: 14),
                                              ),
                                            ),

                                            Container(
                                              width: Get.width*.4,
                                              child: Center(
                                                child: Text(
                                                  data.details,
                                                  style: TextStyle(
                                                      color: Colors.black54,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(right: 15),
                                              child: Container(
                                                child: Text(
                                                  "${data.amount}(+)",
                                                  style: TextStyle(
                                                      color: AppColors.redTextColor,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                  );
                                  })
                            ),




                          ],
                        )),

                    //table content

                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 2,
                      color: Colors.grey,
                    ),
                    lineGap(),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 15, 10),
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
                                        color: Theme.of(context).primaryColor)),
                                Text(controller.formattedTotalDueAmount,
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
                    BlockButtonWidget(
                      width: Get.width * .7,
                      onPressed: () {
            controller.sendDueSMS();
                      },
                      color: AppColors.themeAppColor,
                      text: Text(
                        "Send SMS".tr,
                        style: Get.textTheme.bodyMedium!
                            .merge(const TextStyle(
                            color: Colors.white,
                            fontSize: 12)),
                      ),
                    ).paddingSymmetric(
                        vertical: 5, horizontal: 10),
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
