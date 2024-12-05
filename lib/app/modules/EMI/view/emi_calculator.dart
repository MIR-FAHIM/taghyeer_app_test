import 'dart:ui';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'package:get/get.dart';
import 'package:paystation/app/models/emi/bank_tenure_model.dart';
import 'package:paystation/app/models/emi/emi_bank_list_model.dart';
import 'package:paystation/app/models/emi/emi_calculator_model.dart';
import 'package:paystation/app/models/emi/emi_calculator_tenure_model.dart';
import 'package:paystation/app/modules/EMI/controller/emi_controller.dart';
import 'package:paystation/app/modules/global_widgets/square_card_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/Color.dart';
import 'package:flutter/cupertino.dart';
import 'package:paystation/common/ui.dart';
import '../../global_widgets/block_button_widget.dart';
import 'chart_circular.dart';

class EMICalculator extends GetView<EMIController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {


    return Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,
            centerTitle: true,
            title: Text('EMI Calculator'.tr),
            elevation: 0,
          ),
        ),
        body:
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Obx(
               () {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Container(
                      width: _size.width,
                      height: _size.height * .77,
                      decoration:
                      Ui.getBoxDecoration(color: Colors.white, radius: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  "Product Amount".tr,
                                  style: TextStyle(
                                      color: AppColors.primaryColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                TextFormField(
                                  controller: controller.amountController.value,
                                  keyboardType: TextInputType.number,
                                  style: Get.textTheme.bodyMedium,
                                  obscureText: false,
                                  textAlign: TextAlign.start,
                                  cursorColor:  AppColors.themeAppColor,
                                  decoration: Ui.getInputDecoration(
                                    hintText: "Enter EMI amount".tr,
                                    iconData: null,
                                    imageData: 'assets/collection/4.png',
                                  ),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Text(
                                  'Select Bank',
                                  style: TextStyle(
                                      color: AppColors.primaryColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 8,
                                ),
                                Container(
                                  width: _size.width,
                                  height: _size.height * .08,
                                  decoration: Ui.getBoxDecoration(
                                      color: Colors.white, radius: 10),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: DropdownSearch(
                                      // mode: Mode.MENU,
                                      // dropdownSearchDecoration:
                                      // Ui.getInputDecorationWithIcon(
                                      //   hintText: 'Bank Name',
                                      //   // iconData:
                                      //   //     CupertinoIcons.location_solid,
                                      // ),
                                 //     showSelectedItems: true,
                                      items: (filter, infiniteScrollProps) =>controller.emiBankList.isNotEmpty
                                          ? controller.emiBankList!
                                          .map((item) => item.name!)
                                          .toList()
                                          : [],
                                      onChanged: (input) {
                                        controller.selectedBank.value =
                                            input.toString();

                                        List<DatumEmiBank> a = controller
                                            .emiBankList.value
                                            .where((element) =>
                                        element.name ==
                                            controller.selectedBank.value)
                                            .toList();

                                        controller.bankID.value =
                                            a[0].id!.toString();

                                        controller.getEmiBankTenureCalculatorListController(controller.bankID.value, "104");
                                      },
                                      selectedItem: controller.selectedBank.value,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  'Tenure Period',
                                  style: TextStyle(
                                      color: AppColors.primaryColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  height: 50,
                                  decoration: Ui.getBoxDecoration(
                                      color: Colors.white, radius: 10),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: DropdownSearch(
                                      // mode: Mode.MENU,
                                      // showSelectedItems: true,
                                      // dropdownSearchDecoration:
                                      // Ui.getInputDecorationWithIcon(
                                      //   hintText: 'Period',
                                      //   // iconData:
                                      //   //     CupertinoIcons.location_solid,
                                      // ),
                                      items: (filter, infiniteScrollProps) =>controller.emiBankCalculatorTenureList.isNotEmpty
                                          ? controller.emiBankCalculatorTenureList!
                                          .map((item) => item.tenure!)
                                          .toList()
                                          : [],
                                      onChanged: (input) {
                                        controller.selectedTenure.value =
                                            input.toString();

                                        List<DatumTenureCal> a = controller
                                            .emiBankCalculatorTenureList.value
                                            .where((element) =>
                                        element.tenure.toString() ==
                                            controller.selectedTenure.value)
                                            .toList();

                                        controller.tenureID.value =
                                            a[0].id!.toString();

                                        controller.tenureRate.value =
                                            a[0].rate!.toString();



                                      },
                                      selectedItem: controller.selectedTenure.value,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                controller.selectedBank.value == "The City" ?
                                Container(
                                  child: Column(
                                    children: [
                                      Text(
                                        'Select Card',
                                        style: TextStyle(
                                            color: AppColors.primaryColor,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),

                                      // Container(
                                      //   width: _size.width * .43,
                                      //   height: _size.height * .08,
                                      //   decoration: Ui.getBoxDecoration(
                                      //       color: Colors.white, radius: 10),
                                      //   child: Padding(
                                      //     padding: const EdgeInsets.all(16.0),
                                      //     child: DropdownSearch(
                                      //       // mode: Mode.MENU,
                                      //       // dropdownSearchDecoration:
                                      //       // Ui.getInputDecorationWithIcon(
                                      //       //   hintText: 'mastercard',
                                      //       //   // iconData:
                                      //       //   //     CupertinoIcons.location_solid,
                                      //       // ),
                                      //       // showSelectedItems: false,
                                      //       items: [
                                      //         CardModel("mastercard", 1),
                                      //         CardModel("visa card", 2),
                                      //         CardModel("amex card", 3),
                                      //         CardModel("nexus pay", 4),
                                      //       ].map((item) => item!.name).toList(),
                                      //       onChanged: (input) {},
                                      //       selectedItem:
                                      //       controller.selectedCard.value,
                                      //     ),),),
                                    ],
                                  ),
                                ) : Container(),


                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: List.generate(
                                      150 ~/ 2,
                                          (index) => Expanded(
                                        child: Container(
                                          color: index % 2 == 0
                                              ? Colors.transparent
                                              : Colors.grey,
                                          height: 2,
                                        ),
                                      )),
                                ),

                                SizedBox(
                                  height: 20,
                                ),
                                Text("Payment gateway charge bear by"),
                                Container(
                                  color: AppColors.themeAppColor.withOpacity(.2),
                                  width: Get.width  * .9,
                                  height: Get.height * .1,
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: Get.width * .4,
                                        child: RadioListTile(
                                          title: Text(
                                            "Customer",
                                            style: TextStyle(fontSize: 12),
                                          ),
                                          value: 0,
                                          groupValue: controller.grpPaymentbearByValueCus.value,

                                          toggleable : true,
                                          onChanged: (value) {
                                            print("hjggh");
                                            //controller.radioSelect.value = "Lead MarketPlaces";
                                            if( controller.grpPaymentbearByValueCus.value == 1){
                                              controller.grpPaymentbearByValueCus.value =0;
                                            }else{
                                              controller.grpPaymentbearByValueCus.value=
                                                  int.parse(value.toString());
                                            }


                                          },
                                        ),
                                      ),
                                      SizedBox(
                                        width:  Get.width * .4,
                                        child: RadioListTile(
                                          title: Text(
                                            "Merchant",
                                            style: TextStyle(fontSize: 12),
                                          ),
                                          value: 1,
                                          groupValue: controller.grpPaymentbearByValueCus.value,

                                          toggleable : true,
                                          onChanged: (value) {
                                            print("hjggh");
                                            //controller.radioSelect.value = "Lead MarketPlaces";
                                            if( controller.grpPaymentbearByValueCus.value == 1){
                                              controller.grpPaymentbearByValueCus.value =0;
                                            }else{
                                              controller.grpPaymentbearByValueCus.value=
                                                  int.parse(value.toString());
                                            }


                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text("Emi charge bear by"),
                                Container(
                                  color: AppColors.themeAppColor.withOpacity(.2),
                                  width: Get.width  * .9,
                                  height: Get.height * .1,
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: Get.width * .4,
                                        child: RadioListTile(
                                          title: Text(
                                            "Customer",
                                            style: TextStyle(fontSize: 12),
                                          ),
                                          value: 0,
                                          groupValue: controller.grpChargeBeer.value,

                                          toggleable : true,
                                          onChanged: (value) {
                                            print("hjggh");
                                            //controller.radioSelect.value = "Lead MarketPlaces";
                                            if( controller.grpChargeBeer.value == 1){
                                              controller.grpChargeBeer.value =0;
                                            }else{
                                              controller.grpChargeBeer.value=
                                                  int.parse(value.toString());
                                            }


                                          },
                                        ),
                                      ),
                                      SizedBox(
                                        width:  Get.width * .4,
                                        child: RadioListTile(
                                          title: Text(
                                            "Merchant",
                                            style: TextStyle(fontSize: 12),
                                          ),
                                          value: 1,
                                          groupValue: controller.grpChargeBeer.value,

                                          toggleable : true,
                                          onChanged: (value) {
                                            print("hjggh");
                                            //controller.radioSelect.value = "Lead MarketPlaces";
                                            if( controller.grpChargeBeer.value == 1){
                                              controller.grpChargeBeer.value =0;
                                            }else{
                                              controller.grpChargeBeer.value=
                                                  int.parse(value.toString());
                                            }


                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    BlockButtonWidget(
                      onPressed: () {
                        if (controller.amountController.value.text.isEmpty) {
                          Get.showSnackbar(Ui.ErrorSnackBar(
                              message: "Please give an amount", title: 'Error'.tr));
                        } else if(controller.bankID.value.isEmpty){
                          Get.showSnackbar(Ui.ErrorSnackBar(
                              message: "Please select a bank", title: 'Error'.tr));
                        }  else if(controller.tenureID.value.isEmpty){
                          Get.showSnackbar(Ui.ErrorSnackBar(
                              message: "Please select tenure period", title: 'Error'.tr));
                        }
                        else {

                          controller.emiCalculatorController(context);
                        }

                        // controller.getPaymentCollectionUrl(false);
                      },
                      color:  AppColors.themeAppColor,
                      text: Text(
                        "Calculate EMI".tr,
                        style: Get.textTheme.bodyMedium!
                            .merge(const TextStyle(color: Colors.white)),
                      ),
                    ).paddingSymmetric(vertical: 10, horizontal: 20),





                  ],
                );
              }
            ),
          ),
        )

    );
  }
}
