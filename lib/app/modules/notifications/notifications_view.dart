import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/Due/Widget/tab_bar.dart';
import 'package:paystation/app/modules/notifications/widgets/notification_tab_bar.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class NotificationsView2 extends StatefulWidget {
  const NotificationsView2({Key? key}) : super(key: key);

  @override
  State<NotificationsView2> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView2> with TickerProviderStateMixin {
  TabController? tabController;
  int currentTabIndex = 0;
  void onTabChange() {
    setState(() {
      currentTabIndex = tabController!.index;
      print(currentTabIndex);
    });
  }

  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);

    // tabController.addListener(() {
    //   onTabChange();
    // });

    super.initState();
  }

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
            title: Text('Notification'.tr),
            elevation: 0,
          ),
        ),
        body: Container(
          width: _size.width,
          // margin: EdgeInsets.all(20),
          margin: EdgeInsets.only(left: 20, top: 5, right: 20, bottom: 20),
          // decoration: Ui.getBoxDecoration(color: Colors.white),
          child: Column(
            children: [
              Container(),
              NotificationsTabBar(tabController: tabController!),
              Expanded(
                child: Container(
                  child: TabBarView(
                    controller: tabController,
                    children: [
                      //General Notifications

                      Container(
                        height: _size.height,
                        width: _size.width,
                        child: Column(
                          children: [
                            SizedBox(height: 5),
                            Padding(
                              padding: const EdgeInsets.only(top: 10, bottom: 10, left: 2, right: 2),
                              child: Container(
                                decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(0),
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 120.0,
                                        // width: 200.0,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(topLeft: Radius.circular(10.0), topRight: Radius.circular(10.0)),
                                          image: DecorationImage(image: AssetImage('assets/start_after_signup.png'), fit: BoxFit.cover),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8, right: 8, top: 8),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Robi',
                                              style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 13),
                                            ),
                                            Text(
                                              '20-Apr-2022 01:52',
                                              style: TextStyle(color: AppColors.homeTextColor3, fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
                                        child: Text(
                                          '201:Successfully TopUp Tk 2 to 01943046188, Transaction ID R220420.1352.280062 Comm: 0.04 Curent Balance 94.08',
                                          style: TextStyle(color: AppColors.primaryColor, fontSize: 12),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      //Rechrage Notifications
                      Container(
                        height: _size.height,
                        width: _size.width,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10, left: 2, right: 2),
                              child: Container(
                                decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 12, left: 8, bottom: 12, right: 8),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                '01943046188',
                                                style: TextStyle(color: AppColors.homeTextColor1, fontWeight: FontWeight.bold, fontSize: 14),
                                              ),
                                              SizedBox(width: 5),
                                              Container(
                                                height: 15,
                                                width: 70,
                                                decoration: BoxDecoration(
                                                  color: AppColors.greenTextColor,
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 6, right: 6),
                                                  child: Center(
                                                    child: Text(
                                                      'Success',
                                                      style: TextStyle(color: AppColors.homeCardBg, fontSize: 10),
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                          Text(
                                            '20-Apr-2022 01:52',
                                            style: TextStyle(color: AppColors.homeTextColor3, fontSize: 10),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 5),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Trx ID : R220420.1352.280062',
                                            style: TextStyle(color: AppColors.homeTextColor3, fontSize: 11),
                                          ),
                                          Text(
                                            '৳ 00.00',
                                            style: TextStyle(color: AppColors.homeTextColor1, fontWeight: FontWeight.bold, fontSize: 14),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10, left: 2, right: 2),
                              child: Container(
                                decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 12, left: 8, bottom: 12, right: 8),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                '01693293709',
                                                style: TextStyle(color: AppColors.homeTextColor1, fontWeight: FontWeight.bold, fontSize: 14),
                                              ),
                                              SizedBox(width: 5),
                                              Container(
                                                height: 15,
                                                width: 70,
                                                decoration: BoxDecoration(
                                                  color: AppColors.redTextColor,
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 6, right: 6),
                                                  child: Center(
                                                    child: Text(
                                                      'Fail',
                                                      style: TextStyle(color: AppColors.homeCardBg, fontSize: 10),
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                          Text(
                                            '20-Apr-2022 01:52',
                                            style: TextStyle(color: AppColors.homeTextColor3, fontSize: 10),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 5),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Trx ID : R220420.1352.280062',
                                            style: TextStyle(color: AppColors.homeTextColor3, fontSize: 11),
                                          ),
                                          Text(
                                            '৳ 00.00',
                                            style: TextStyle(color: AppColors.homeTextColor1, fontWeight: FontWeight.bold, fontSize: 14),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      //Transactions Notifications
                      Container(
                        height: _size.height,
                        width: _size.width,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10, left: 2, right: 2),
                              child: Container(
                                decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 12, left: 8, bottom: 12, right: 8),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 8,
                                      ),
                                      Image.asset(
                                        "assets/collection/1.png",
                                        height: 35,
                                        width: 35,
                                        color: AppColors.themeAppColor,
                                      ),
                                      SizedBox(
                                        width: 8,
                                      ),
                                      Container(
                                        width: 240,
                                        child: Column(
                                          // mainAxisAlignment:
                                          //     MainAxisAlignment.spaceEvenly,
                                          // crossAxisAlignment:
                                          //     CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  'Manik Mia',
                                                  style: TextStyle(color: AppColors.homeTextColor1, fontWeight: FontWeight.bold, fontSize: 14),
                                                ),
                                                Text(
                                                  '20-Apr-2022 01:52',
                                                  style: TextStyle(color: AppColors.homeTextColor3, fontSize: 10),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 5),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  'Ph : 01683293709',
                                                  style: TextStyle(color: AppColors.homeTextColor3, fontSize: 11),
                                                ),
                                                Text(
                                                  '৳ 00.00',
                                                  style: TextStyle(color: AppColors.homeTextColor1, fontWeight: FontWeight.bold, fontSize: 14),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 5),
                                            Row(
                                              children: [
                                                Container(
                                                  height: 20,
                                                  width: 50,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(color: AppColors.homeTextColor3, width: 1),
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(left: 6, right: 6),
                                                    child: Center(
                                                      child: Text(
                                                        'Nagad',
                                                        style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.homeTextColor3, fontSize: 10),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 10),
                                                Container(
                                                  height: 20,
                                                  width: 50,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.redTextColor,
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(left: 6, right: 6),
                                                    child: Center(
                                                      child: Text(
                                                        'ক্রয়',
                                                        style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.homeCardBg, fontSize: 10),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ));
  }
}
