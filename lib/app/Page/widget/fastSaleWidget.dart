import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/Page/all_item_list.dart';

import 'package:paystation/app/Page/fast_sale_view.dart';
import 'package:paystation/app/Page/sale_payment_system.dart';
import 'package:paystation/app/modules/Sales/views/fast_sale.dart';
import 'package:paystation/app/modules/contacts_list/contact_list_view.dart';
import 'package:paystation/common/Color.dart';

import 'package:paystation/common/ui.dart';

class FastSaleWidget extends StatelessWidget {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        // mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            // width: _size.width,
            // height: _size.height * 0.2,
            child: Padding(
              padding: const EdgeInsets.only(top: 15, left: 18, right: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Get.to(ContactListView());
                    },
                    child: Container(
                      child: Image.asset(
                        "assets/icons/avatar.png",
                        width: 30,
                        height: 30,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => Get.to(AllItemListView()),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      height: 25,
                      decoration: BoxDecoration(
                        color: Theme.of(context).secondaryHeaderColor,
                        border: Border.all(
                            color: Theme.of(context).primaryColor, width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Total Item'.tr + "১",
                          style: TextStyle(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: _size.width,
            // height: _size.height * 0.5,
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Padding(
                //   padding: const EdgeInsets.all(15.0),
                //   child: InkWell(
                //     onTap: () {
                //       Get.to(FastSaleViewScreen());
                //     },
                //     child: Container(
                //       width: _size.width,
                //       height: _size.width * .12,
                //       decoration: Ui.getBoxDecoration(
                //           color: AppColors.themeAppColor, radius: 10),
                //       child: Padding(
                //         padding: const EdgeInsets.all(10.0),
                //         child: Center(
                //           child: Row(
                //             mainAxisAlignment: MainAxisAlignment.center,
                //             children: [
                //               Image.asset(
                //                 "assets/images/shopping-cart.png",
                //                 width: 30,
                //                 height: 30,
                //               ),
                //               Padding(
                //                 padding: const EdgeInsets.only(left: 5),
                //                 child: Text(
                //                   'মোট ৳',
                //                   style: Get.textTheme.headline6!
                //                       .merge(TextStyle(color: Colors.white)),
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 15, right: 15, top: 15, bottom: 8),
                  child: GestureDetector(
                    onTap: () {
                      Get.to(SalePaymentSystem());
                    },
                    child: Container(
                      width: _size.width,
                      height: _size.width * .12,
                      decoration: Ui.getBoxDecoration(
                          color: AppColors.themeAppColor, radius: 10),
                      child: Stack(
                        children: [
                          Container(
                            width: Get.size.width,
                            height: 60,
                            decoration: Ui.getBoxDecoration(
                                color: AppColors.themeAppColor, radius: 10),
                          ),
                          Align(
                              alignment: Alignment.center,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'মোট ৳ ১৫৬০',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                    color: AppColors.homeCardBg,
                                  ),
                                ),
                              )),
                          Align(
                              alignment: Alignment.centerRight,
                              child: GestureDetector(
                                onTap: () {},
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Icon(
                                    Icons.arrow_forward,
                                    color: AppColors.homeCardBg,
                                    size: 25,
                                  ),
                                ),
                              )),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  padding:
                      EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
                  margin:
                      EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.themeAppColor.withOpacity(0.4),
                          blurRadius: 2,
                          offset: Offset(1, 2)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Product Name".tr + ' *',
                        style: Get.textTheme.bodyMedium,
                        textAlign: TextAlign.start,
                      ),
                      TextFormField(
                        // controller: controller.nameController,
                        keyboardType: TextInputType.text,
                        style: Get.textTheme.bodyMedium,
                        obscureText: false,
                        textAlign: TextAlign.start,
                        // validator: (input) {
                        //   if (controller.nameController.text.isEmpty) {
                        //     return 'This field is required'.tr;
                        //   } else {
                        //     return null;
                        //   }
                        // },
                        cursorColor: AppColors.themeAppColor,
                        decoration: Ui.getInputDecoration(
                          hintText: "Enter Product Name".tr,
                          iconData: null,
                          imageData: 'assets/collection/6.png',
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
                  margin:
                      EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.themeAppColor.withOpacity(0.4),
                          blurRadius: 2,
                          offset: Offset(1, 2)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Price".tr + ' *',
                        style: Get.textTheme.bodyMedium,
                        textAlign: TextAlign.start,
                      ),
                      TextFormField(
                        // controller: controller.nameController,
                        keyboardType: TextInputType.text,
                        style: Get.textTheme.bodyMedium,
                        obscureText: false,
                        textAlign: TextAlign.start,
                        // validator: (input) {
                        //   if (controller.nameController.text.isEmpty) {
                        //     return 'This field is required'.tr;
                        //   } else {
                        //     return null;
                        //   }
                        // },
                        cursorColor: AppColors.themeAppColor,
                        decoration: Ui.getInputDecoration(
                          hintText: "Enter Price".tr,
                          iconData: null,
                          imageData: 'assets/collection/2.png',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: InkWell(
                  onTap: () {},
                  child: Container(
                    width: 120,
                    height: _size.width * .10,
                    decoration: Ui.getBoxDecoration(
                        color: AppColors.themeAppColor, radius: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Text(
                            'Add'.tr,
                            style: Get.textTheme.bodyMedium!.merge(
                                TextStyle(color: Colors.white, fontSize: 13)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
