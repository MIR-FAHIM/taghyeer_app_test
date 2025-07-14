import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/daily_report/widget/report_detail_report_table.dart';
import 'package:paystation/app/modules/daily_report/widget/report_view_by_card.dart';
import 'package:paystation/app/modules/global_widgets/square_card_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/daily_report_controller.dart';
import 'package:flutter/cupertino.dart';

class DetailReportView extends GetView<DailyReportController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          centerTitle: true,
          title: Text('Detail Report'.tr),
          elevation: 0,
          actions: [
            IconButton(
                onPressed: () {
                  Get.toNamed(Routes.Notification_View);
                },
                icon: Icon(
                  CupertinoIcons.bell,
                  color: Colors.white70,
                )),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(() {
              return   Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.selectDateRange('from');
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: SizedBox(
                          width: size.width * .35,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // IconButton(
                                //     onPressed: () {},
                                //     icon: const Icon(
                                //       Icons.arrow_back_ios,
                                //       color: AppColors.themeAppColor,
                                //     )),
                                Center(
                                  child: Text(
                                    'From ${controller.fromDate.value}',
                                    style:  TextStyle(
                                      color: AppColors.themeAppColor,
                                    ),
                                  ),
                                ),
                                // IconButton(
                                //     onPressed: () {},
                                //     icon: const Icon(
                                //       Icons.arrow_forward_ios,
                                //       color: AppColors.themeAppColor,
                                //     )),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  IconButton(onPressed: (){
                    if(controller.tableView.value == true){
                      controller.tableView.value = false;
                    }else{
                      controller.tableView.value = true;
                    }

                  },
                      icon: Icon(Icons.table_chart)),
                  GestureDetector(
                    onTap: () {
                      controller.selectDateRange('to');
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: SizedBox(
                          width: size.width * .35,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // IconButton(
                                //     onPressed: () {},
                                //     icon: const Icon(
                                //       Icons.arrow_back_ios,
                                //       color: AppColors.themeAppColor,
                                //     )),
                                Center(
                                  child: Text(
                                    'To ${controller.toDate.value}',
                                    style:  TextStyle(
                                      color: AppColors.themeAppColor,
                                    ),
                                  ),
                                ),
                                // IconButton(
                                //     onPressed: () {},
                                //     icon: const Icon(
                                //       Icons.arrow_forward_ios,
                                //       color: AppColors.themeAppColor,
                                //     )),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
            SizedBox(
              height: 10,
            ),
            Obx(() {
              if (controller.reportDetailTable
                  .value.isNotEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: _size.height*.75,
                    width: _size.width,
                    color: Colors.white,
                    child: controller.tableView.value == false ? DataCardWidget() : DataTableWidget(),
                  ),
                );
              } else {
                return SizedBox(
                    height: size.width,
                    width: size.width,
                    child: Center(
                      child: Ui.noDataFound(),
                    ));
              }
            })
          ],
        ),
      ),
    );
  }
}
