import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/modules/inbox/widgets/transactions_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/inbox_controller.dart';

class InboxView extends GetView<InboxController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: MainDrawerWidget(),
      appBar: PreferredSize(
        preferredSize: const Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          centerTitle: true,
          title: Text('Inbox'.tr),
          automaticallyImplyLeading: false,
          elevation: 0,
          actions: [
            IconButton(
                onPressed: () {
                  Get.toNamed(Routes.Notification_View);
                },
                icon: const Icon(
                  CupertinoIcons.bell,
                  color: Colors.white70,
                )),
            IconButton(
                onPressed: () => {Scaffold.of(context).openEndDrawer()},
                icon: const Icon(
                  Icons.menu,
                  color: Colors.white70,
                )),
          ],
        ),
      ),
      body: WillPopScope(
        onWillPop: () async {
          final value = await showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  content: const Text('Are you sure you want to exit?'),
                  actions: [
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      //return false when click on "NO"
                      child: const Text('No'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      //return true when click on "Yes"
                      child: const Text('Yes'),
                    ),
                  ],
                );
              });
          return value == true;
        },
        child: RefreshIndicator(
          color: AppColors.themeAppColor,
          onRefresh: () async {
            await controller.getTransactionTypes();
          },
          child: Obx(() => WillPopScope(
                onWillPop: () {
                  Get.offAllNamed(Routes.ROOT);

                  return Future.value(false);
                },
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              controller.selectDate('from');
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: SizedBox(
                                  width: size.width * .4,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 15.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                            style: TextStyle(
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
                          GestureDetector(
                            onTap: () {
                              controller.selectDate('to');
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: SizedBox(
                                  width: size.width * .4,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 15.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                            style: TextStyle(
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
                      ),

                      ///end of date

                      // Padding(
                      //   padding: const EdgeInsets.all(10.0),
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //     children: [
                      //       GestureDetector(
                      //         onTap: () {
                      //           controller.selectedIndex.value = 0;
                      //         },
                      //         child: Container(
                      //           width: Get.size.width * .45,
                      //           decoration: Ui.getBoxDecoration(
                      //             color: controller.selectedIndex.value == 0 ? const AppColors.themeAppColor : Colors.white,
                      //             radius: 10,
                      //           ),
                      //           child: Center(
                      //               child: Padding(
                      //             padding: const EdgeInsets.all(8.0),
                      //             child: Text(
                      //               'Notification'.tr,
                      //               style: TextStyle(
                      //                 color: controller.selectedIndex.value == 0 ? Colors.white : const AppColors.themeAppColor,
                      //               ),
                      //             ),
                      //           )),
                      //         ),
                      //       ),
                      //       GestureDetector(
                      //         onTap: () async {
                      //           controller.selectedIndex.value = 1;
                      //           await controller.getTransactionTypes();
                      //         },
                      //         child: Container(
                      //           width: Get.size.width * .45,
                      //           decoration: Ui.getBoxDecoration(
                      //             color: controller.selectedIndex.value == 1 ? const AppColors.themeAppColor : Colors.white,
                      //             radius: 10,
                      //           ),
                      //           child: Center(
                      //               child: Padding(
                      //             padding: const EdgeInsets.all(8.0),
                      //             child: Text(
                      //               'Transactions'.tr,
                      //               style: TextStyle(
                      //                 color: controller.selectedIndex.value == 1 ? Colors.white : const AppColors.themeAppColor,
                      //               ),
                      //             ),
                      //           )),
                      //         ),
                      //       )
                      //     ],
                      //   ),
                      // ),
                      // controller.pages[controller.selectedIndex.value]

                      TransactionWidget()
                    ],
                  ),
                ),
              )),
        ),
      ),
    );
  }
}
