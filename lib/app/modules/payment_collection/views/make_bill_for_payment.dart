import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/drop_down_search_widget.dart';
import 'package:paystation/app/modules/global_widgets/text_field_widget.dart';
import 'package:paystation/app/modules/payment_collection/widgets/payment_collect_drawer.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/payment_collection_controller.dart';

class MakeBillPaymentCollectionView extends GetView<PaymentCollectionController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size(65, 65),
        child: AppBar(
          backgroundColor:  AppColors.themeAppColor,
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Text('Make the bill'.tr),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () => Get.back(),
          ),
          actions: [
            IconButton(
                onPressed: () {},
                icon: const Icon(
                  CupertinoIcons.bell,
                  color: Colors.white70,
                )),
            // Builder(
            //   builder: (context) => // Ensure Scaffold is in context
            //       IconButton(
            //           onPressed: () => {Scaffold.of(context).openEndDrawer()},
            //           icon: Icon(
            //             Icons.menu,
            //             color: Colors.white70,
            //           )),
            // )
          ],
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Form(
          key: controller.paymentFormKeyShare,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
                margin: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(color:  AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: const Offset(0, 2)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Product Description".tr,
                      style: Get.textTheme.bodyMedium,
                      textAlign: TextAlign.start,
                    ),
                    TextFormField(
                      controller: controller.descController,
                      keyboardType: TextInputType.text,
                      style: Get.textTheme.bodyMedium,
                      obscureText: false,
                      textAlign: TextAlign.start,
                      cursorColor:  AppColors.themeAppColor,
                      decoration: Ui.getInputDecoration(
                        hintText: "Enter Product Description".tr,
                        iconData: null,
                        imageData: 'assets/collection/4.png',
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
                margin: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(color:  AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: const Offset(0, 2)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Amount".tr + ' *',
                      style: Get.textTheme.bodyMedium,
                      textAlign: TextAlign.start,
                    ),
                    TextFormField(
                      controller: controller.amountController,
                      keyboardType: TextInputType.number,
                      style: Get.textTheme.bodyMedium,
                      validator: (input) {
                        if (controller.amountController.text.isEmpty) {
                          return 'Please enter valid amount'.tr;
                        } else if (double.parse(controller.amountController.text) <= 0) {
                          return 'Please enter valid amount'.tr;
                        } else {
                          return null;
                        }
                      },
                      obscureText: false,
                      textAlign: TextAlign.start,
                      cursorColor:  AppColors.themeAppColor,
                      decoration: Ui.getInputDecoration(
                        hintText: "Enter Amount".tr,
                        iconData: null,
                        imageData: 'assets/collection/2.png',
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
                margin: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(color:  AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: const Offset(0, 2)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Customer Name".tr + ' *',
                      style: Get.textTheme.bodyMedium,
                      textAlign: TextAlign.start,
                    ),
                    TextFormField(
                      controller: controller.nameController,
                      keyboardType: TextInputType.text,
                      style: Get.textTheme.bodyMedium,
                      obscureText: false,
                      textAlign: TextAlign.start,
                      validator: (input) {
                        if (controller.nameController.text.isEmpty) {
                          return 'This field is required'.tr;
                        } else {
                          return null;
                        }
                      },
                      cursorColor:  AppColors.themeAppColor,
                      decoration: Ui.getInputDecoration(
                        hintText: "Enter Customer Name".tr,
                        iconData: null,
                        imageData: 'assets/collection/1.png',
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
                margin: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(color:  AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: const Offset(0, 2)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Customer Email Address".tr,
                      style: Get.textTheme.bodyMedium,
                      textAlign: TextAlign.start,
                    ),
                    TextFormField(
                      controller: controller.emailController,
                      keyboardType: TextInputType.text,
                      style: Get.textTheme.bodyMedium,
                      obscureText: false,
                      textAlign: TextAlign.start,
                      cursorColor:  AppColors.themeAppColor,
                      decoration: Ui.getInputDecoration(
                        hintText: "Enter Customer Email Address".tr,
                        iconData: CupertinoIcons.mail,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
                margin: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(color:  AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: const Offset(0, 2)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Customer Mobile No".tr + ' *',
                      style: Get.textTheme.bodyMedium,
                      textAlign: TextAlign.start,
                    ),
                    TextFormField(
                      controller: controller.phoneController,
                      keyboardType: TextInputType.phone,
                      style: Get.textTheme.bodyMedium,
                      validator: (input) {
                        if (controller.phoneController.text.length != 11) {
                          return 'Invalid phone number'.tr;
                        } else {
                          return null;
                        }
                      },
                      obscureText: false,
                      textAlign: TextAlign.start,
                      cursorColor:  AppColors.themeAppColor,
                      decoration: Ui.getInputDecoration(
                        hintText: "Enter Customer Mobile No.".tr,
                        iconData: CupertinoIcons.device_phone_portrait,
                      ),
                    ),
                  ],
                ),
              ),
              BlockButtonWidget(
                onPressed: () {
                  Get.focusScope!.unfocus();
                  controller.sharePaymentCollectionUrl(true);
                },
                color:  AppColors.themeAppColor,
                text: Text(
                  "Share Link".tr,
                  style: Get.textTheme.bodyMedium!.merge(const TextStyle(color: Colors.white)),
                ),
              ).paddingSymmetric(vertical: 10, horizontal: 20),
            ],
          ),
        ),
      ),
    );
  }
}
