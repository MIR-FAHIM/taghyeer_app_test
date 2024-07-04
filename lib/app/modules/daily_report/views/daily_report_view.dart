import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/global_widgets/square_card_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/daily_report_controller.dart';
import 'package:flutter/cupertino.dart';

class DailyReportView extends GetView<DailyReportController> {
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
          title: Text('Daily & Period'.tr),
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
              return GestureDetector(
                onTap: () {
                  controller.selectDate();
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    width: _size.width,
                    decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Center(
                          child: Column(
                        children: [
                          Text(
                            '${controller.dateTime.value}',
                            style: TextStyle(
                              color: AppColors.themeAppColor,
                            ),
                          ),
                        ],
                      )),
                    ),
                  ),
                ),
              );
            }),
            SizedBox(
              height: 20,
            ),
            Obx(() {
              if (controller.dailyReportLoaded.isTrue) {
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: _size.height,
                    width: _size.width,
                    color: Colors.white,
                    child: GridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        primary: false,
                        shrinkWrap: true,
                        crossAxisCount: 3,
                        crossAxisSpacing: 8.0,
                        mainAxisSpacing: 8.0,
                        childAspectRatio: 1.4,
                        children: List.generate(controller.dailyReport.length, (index) {
                          return GestureDetector(
                            onTap: (){
                              if( controller.dailyReport[index]['title'] == "Payment Collection"){
                                Get.toNamed(Routes.PAYMENT_COLLECTION_HISTORY);
                              }
                            },
                            child: AnimationConfiguration.staggeredGrid(
                              position: index,
                              duration: const Duration(milliseconds: 475),
                              columnCount: 3,
                              child: SlideAnimation(
                                horizontalOffset: 50.0,
                                child: FadeInAnimation(
                                  child: Container(
                                    height: 100,
                                    width: 100,
                                    decoration: Ui.getBoxDecoration(
                                      color: Colors.white,
                                      radius: 5,
                                    ),
                                    child: Center(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            '৳ ${controller.dailyReport[index]['balance']}',
                                            style: TextStyle(
                                              color: AppColors.themeAppColor,
                                            ),
                                          ),
                                          Text(
                                            controller.dailyReport[index]['title'],
                                            style: TextStyle(
                                              color: AppColors.themeAppColor,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        })),
                  ),
                );
              } else {
                return SizedBox(
                  height: size.width,
                  width: size.width,
                  child: Center(
                    child: Ui.customLoader(),
                  ),
                );
              }
            })
          ],
        ),
      ),
    );
  }
}
