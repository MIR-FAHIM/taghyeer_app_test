import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/global_widgets/drawer_link_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';

class RechargeDrawer extends StatelessWidget {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
              child: Center(
            child: Text(
              'Pay Plus'.tr,
              style: TextStyle(
                fontSize: 35,
                color: AppColors.themeAppColor,
              ),
            ),
          )),

          // DrawerLinkWidget(
          //   icon: 'assets/drawer/report.png',
          //   text: "Recharge Report".tr,
          //   onTap: (e) {
          //     Get.toNamed(Routes.RECHARGE_REPORT);
          //   },
          // ),
          DrawerLinkWidget(
            icon: 'assets/drawer/search.png',
            text: "Recharge Report".tr,
            onTap: (e) {
              Get.toNamed(Routes.NUMBER_CHECK);
            },
          ),

          // DrawerLinkWidget(
          //   icon: 'assets/drawer/1.png',
          //   text: "Sign Out".tr,
          //   onTap: (e) {
          //     Get.find<AuthService>().removeCurrentUser();
          //     Get.offAndToNamed(Routes.CHECK_PHONE_NUMBER);
          //   },
          // ),
          SizedBox(
            height: 5,
          ),
        ],
      ),
    );
  }
}
