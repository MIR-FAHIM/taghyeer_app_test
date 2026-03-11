import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:taghyeer/common/Color.dart';
import '../../global_widgets/main_drawer_widget.dart';

import '../controllers/root_controller.dart';

class RootView extends GetView<RootController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: controller.currentPage,
        endDrawer: MainDrawerWidget(),
        bottomNavigationBar: BottomAppBar(

          elevation: 10,
          child: Container(
            height: 60,

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                MaterialButton(
                  minWidth: 30,
                  onPressed: () {
                    controller.currentIndex.value = 0;
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Image(
                        height: 16,
                        width: 16,
                        image: AssetImage('assets/product.png'),
                        color: controller.currentIndex.value == 0
                            ? AppColors.themeAppColor
                            : Colors.grey,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          'Products'.tr,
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
                        image: AssetImage('assets/post.png'),
                        color: controller.currentIndex.value == 1
                            ? AppColors.themeAppColor
                            : Colors.grey,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          'Posts'.tr,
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
                        image: AssetImage('assets/setting.png'),
                        color: controller.currentIndex.value == 2
                            ? AppColors.themeAppColor
                            : Colors.grey,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          'Settings'.tr,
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
