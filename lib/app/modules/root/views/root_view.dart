import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/common/Color.dart';
import '../../global_widgets/main_drawer_widget.dart';
import '../../home/controllers/home_controller.dart';
import '../controllers/root_controller.dart';

class RootView extends GetView<RootController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: controller.currentPage,
        endDrawer: MainDrawerWidget(),
        bottomNavigationBar: BottomAppBar(
          // shape: CircularNotchedRectangle(),
          //notchMargin: 15,
          color: AppColors.backgroundColor,
          shadowColor: AppColors.backgroundColor,
          surfaceTintColor: AppColors.backgroundColor,
          elevation: 10,
          child: Container(
            height: 60,
            decoration: BoxDecoration(color: Colors.white, boxShadow: [
              BoxShadow(
                  color: Colors.white, blurRadius: 2, offset: Offset(0, 2)),
            ]),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                MaterialButton(
                  minWidth: 30,
                  onPressed: () {
                    controller.currentIndex.value = 0;
                    Get.lazyPut<HomeController>(
                      () => HomeController(),
                    );
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Image(
                        height: 16,
                        width: 16,
                        image: AssetImage('assets/icons/home.png'),
                        color: controller.currentIndex.value == 0
                            ? AppColors.themeAppColor
                            : Colors.grey,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          'Home'.tr,
                          style: TextStyle(
                            color: controller.currentIndex.value == 0
                                ? AppColors.themeAppColor
                                : Colors.grey,
                            fontWeight: FontWeight.normal,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                MaterialButton(
                  minWidth: 30,
                  onPressed: () {
                    controller.currentIndex.value = 1;
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Image(
                        height: 16,
                        width: 16,
                        image: AssetImage('assets/icons/gift.png'),
                        color: controller.currentIndex.value == 1
                            ? AppColors.themeAppColor
                            : Colors.grey,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          'QR'.tr,
                          style: TextStyle(
                            color: controller.currentIndex.value == 1
                                ? AppColors.themeAppColor
                                : Colors.grey,
                            fontWeight: FontWeight.normal,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                MaterialButton(
                  minWidth: 30,
                  onPressed: () {
                    controller.currentIndex.value = 2;
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Image(
                        height: 16,
                        width: 16,
                        image: AssetImage('assets/icons/email.png'),
                        color: controller.currentIndex.value == 2
                            ? AppColors.themeAppColor
                            : Colors.grey,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          'Inbox'.tr,
                          style: TextStyle(
                            color: controller.currentIndex.value == 2
                                ? AppColors.themeAppColor
                                : Colors.grey,
                            fontWeight: FontWeight.normal,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
