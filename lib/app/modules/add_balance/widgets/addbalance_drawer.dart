import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/global_widgets/drawer_link_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/Color.dart';



class AddBalanceDrawer extends StatelessWidget {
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
              style:  TextStyle(
                fontSize: 35,
                color: AppColors.themeAppColor,
              ),
            ),
          )),
          DrawerLinkWidget(
            icon: 'assets/drawer/search.png',
            text: "Transaction Verify".tr,
            onTap: (e) {
              Get.toNamed(Routes.TRANSACTION_CHARGE);
            },
          ),
          const SizedBox(
            height: 5,
          ),
        ],
      ),
    );
  }
}
