import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/Due/Widget/tab_bar.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/common/Color.dart';

import 'package:get/get.dart';

class OneMonthReport extends GetView<DueDashboardController> {
  const OneMonthReport({Key? key}) : super(key: key);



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
            title: Text('Total due'.tr),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 20, top: 30),
                              child: Text(
                                'Total debit in amount'.tr,
                                style: TextStyle(
                                    color: AppColors.homeTextColor3,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13),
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
                                  child: controller.grandTotalByDate.value.totalPending == null ?Text(
                                    'No Pending in this date range',
                                    style: TextStyle(
                                        color: AppColors.homeTextColor1,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10),
                                  ):
                                  Text(
                                    controller.grandTotalByDate.value.totalPending.toString(),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
                              child: Text(
                                "Select Date Range",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: (){
            controller.pickStartDate(context);
                              },
                              child: Container(
                                margin: EdgeInsets.only(top: 3),
                                width: MediaQuery.of(context).size.width * 0.42,
                                decoration: BoxDecoration(
                                  color: AppColors.SectionCardBg,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child:Center(child: Text( DateFormat('dd-MM-yyyy').format(DateTime.parse(controller.selectedStartDate.value),),)),
                                ),
                              ),
                            ),

                            // End Date Container
                            InkWell(
                              onTap: (){
                                controller.pickEndDate(context);
                              },
                              child: Container(
                                margin: EdgeInsets.only(top: 3),
                                width: MediaQuery.of(context).size.width * 0.42,
                                decoration: BoxDecoration(
                                  color: AppColors.SectionCardBg,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child:  Center(
                                    child: Text(
                                      DateFormat('dd-MM-yyyy').format(DateTime.parse(controller.selectedEndDate.value),),

                                      style: TextStyle(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 30),

                    Container(
                        height: 430,
                        width: _size.width,
                        child: Column(
                          children: [
                            //table heading
                            Container(
                              width: _size.width,
                              height: 50,
                              color: AppColors.SectionHighLightCardBg,
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(width: Get.width*.1,),
                                  Padding(
                                    padding:
                                    const EdgeInsets.only(left: 15),
                                    child: Text(
                                      'date'.tr,
                                      style: TextStyle(
                                          color:
                                          AppColors.homeTextColor1,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                  ),

                                  Text(
                                    'name'.tr,
                                    style: TextStyle(
                                        color: AppColors.homeTextColor1,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        right: 15),
                                    child: Text(
                                      'quantity'.tr,
                                      style: TextStyle(
                                          color:
                                          AppColors.homeTextColor1,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: Get.height*.4,
                              child: ListView.builder(
                                itemCount: controller.dueListByDate.value.length,
                                  itemBuilder: (context, index){
                                  var data = controller.dueListByDate.value[index];
                                  return  Obx(
                                    () {
                                      return Container(
                                          width: _size.width,
                                          height: 50,
                                          color: Colors.white,
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(
                                                width:50,
                                                height:50,
                                                child: Checkbox(
                                                  value: controller.selectedDueListIDModelByDate.contains(data),
                                                  onChanged: (bool? value) {
                                                    controller.toggleDueSelectionByDate(data);
                                                  },

                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                const EdgeInsets.only(left: 15),
                                                child:data.dueLastDate == null
                                          ?Text(

                                                  'No Data',
                                                  style: TextStyle(
                                                      color:
                                                      AppColors.homeTextColor1,
                                                      fontSize: 14),
                                                )
                                                :Text(

                                                  DateFormat.yMd().format(DateTime.parse(data.dueLastDate!)),
                                                  style: TextStyle(
                                                      color:
                                                      AppColors.homeTextColor1,
                                                      fontSize: 14),
                                                ),
                                              ),
                                              Text(
                                                data.name,
                                                style: TextStyle(
                                                    color: AppColors.homeTextColor1,
                                                    fontSize: 14),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 15),
                                                child: Text(
                                                  data.amount,
                                                  style: TextStyle(
                                                      color:
                                                      AppColors.homeTextColor1,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                    }
                                  );
                                  }),
                            )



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
                                controller.grandTotalByDate.value.totalPending == null?
                                Text('No Data',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black54))
                                :Text(controller.grandTotalByDate.value.totalPending.toString(),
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
                    //     Padding(
                    //   padding: const EdgeInsets.all(25),
                    //   child: SingleChildScrollView(
                    //     child: Table(
                    //       columnWidths: const {
                    //         0: FixedColumnWidth(50),
                    //         1: FlexColumnWidth(),
                    //       },
                    //       children: _users.map((user) {
                    //         return TableRow(children: [
                    //           Container(
                    //               color: _users.indexOf(user) % 2 == 0
                    //                   ? Colors.blue[50]
                    //                   : Colors.amber[50],
                    //               padding: const EdgeInsets.all(15),
                    //               child: Text(user['id'].toString())),
                    //           Container(
                    //               color: _users.indexOf(user) % 2 == 0
                    //                   ? Colors.blue[50]
                    //                   : Colors.amber[50],
                    //               padding: const EdgeInsets.all(15),
                    //               child: Text(user['name']))
                    //         ]);
                    //       }).toList(),
                    //       border: TableBorder.all(width: 1, color: Colors.black),
                    //     ),
                    //   ),
                    // ))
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
