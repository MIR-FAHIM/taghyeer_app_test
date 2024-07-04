import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/global_widgets/drawer_link_widget.dart';
import 'package:paystation/app/modules/payment_collection/views/payment_history_view.dart';

import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';

class PaymentCollectionDrawer extends StatelessWidget {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
              child: Center(
            child: Text(
              'Pay Station'.tr,
              style: TextStyle(
                fontSize: 35,
                color: AppColors.themeAppColor,
              ),
            ),
          )),
          // DrawerLinkWidget(
          //   icon: 'assets/images/list.png',
          //   text: "Make the bill".tr,
          //   onTap: (e) {
          //     Get.toNamed(Routes.MAKE_BILL_FOR_PAYMENT_COLLECTION);
          //   },
          // ),
          DrawerLinkWidget(
            icon: 'assets/images/transaction.png',
            text: "Payment Collection History".tr,
            onTap: (e) {
              Get.toNamed(Routes.PAYMENT_COLLECTION_HISTORY);
              //Get.to(PaymentHistoryView());
            },
          ),
          SizedBox(
            height: 5,
          ),
        ],
      ),
    );
  }
}
