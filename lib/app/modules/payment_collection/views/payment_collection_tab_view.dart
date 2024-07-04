import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';

import 'package:paystation/app/modules/payment_collection/widgets/payment_collect_drawer.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/Color.dart';

import 'package:paystation/common/ui.dart';

import '../controllers/payment_collection_controller.dart';

class PaymentCollectionTabBarView extends GetView<PaymentCollectionController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: TabBar(
        controller: controller.tabController,
        indicatorColor: AppColors.primaryColor,
        // indicator: ShapeDecoration(
        //     color: AppColors.primaryColor,
        //     shape: RoundedRectangleBorder(
        //       borderRadius: BorderRadius.circular(12),
        //     )),
        // unselectedLabelColor: Colors.black,
        // labelColor: Color(0xffF15C22),
        tabs: [
          Tab(
              icon: Text(
                'Credit'.tr,
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  // shadows: [
                  //   Shadow(
                  //       color: Colors.black.withOpacity(0.4),
                  //       offset: Offset(2, 2),
                  //       blurRadius: 1),
                  // ]
                ),
              )),
          Tab(
              icon: Text(
                'Debit'.tr,
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  // shadows: [
                  //   Shadow(
                  //       color: Colors.black.withOpacity(0.4),
                  //       offset: Offset(2, 2),
                  //       blurRadius: 1),
                  // ]
                ),
              )),
        ],
      ),
    );
  }
}
