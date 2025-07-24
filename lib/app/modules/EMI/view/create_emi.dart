import 'dart:ui';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/models/emi/bank_tenure_model.dart';
import 'package:paystation/app/models/emi/emi_bank_list_model.dart';
import 'package:paystation/app/models/emi/emi_calculator_tenure_model.dart';
import 'package:paystation/app/modules/EMI/controller/emi_controller.dart';
import 'package:paystation/app/modules/EMI/view/chart_circular.dart';
import 'package:paystation/app/modules/global_widgets/square_card_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:pie_chart/pie_chart.dart';
import '../../bank_information/widgets/bank.dart';
import '../../global_widgets/block_button_widget.dart';

class CreateEMIView extends GetView<EMIController> {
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
          title: Text('Create EMI'.tr, style: TextStyle(color: Colors.white)),
          elevation: 0,
          actions: [
            // IconButton(
            //     onPressed: () {
            //       Get.toNamed(Routes.Notification_View);
            //     },
            //     icon: Icon(
            //       CupertinoIcons.bell,
            //       color: Colors.white70,
            //     )),
            // IconButton(
            //     onPressed: () {
            //       Get.toNamed(Routes.CALCULATOREMI);
            //     },
            //     icon: Icon(
            //       Icons.calculate,
            //       color: Colors.white70,
            //     )),
          ],
        ),
      ),
      body: Obx(() {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: _size.width,
                  height: controller.selectedBank.value == "The City"
                      ? _size.height * .8
                      : _size.height * .8,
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
                              cursorColor: AppColors.themeAppColor,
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
                              'Select Bank'.tr,
                              style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            Container(
                              height: 50,
                              decoration: Ui.getBoxDecoration(
                                  color: Colors.white, radius: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(0.0),
                                child: DropdownButton<DatumEmiBank>(
                                  underline: Container(),
                                  value: controller.emiBankModel.value,
                                  icon: Icon(Icons
                                      .arrow_drop_down), // Icon inside the dropdown button
                                  onChanged: (DatumEmiBank? newValue) {
                                    controller.emiBankModel.value = newValue!;
                                    controller.selectedBank.value =
                                        newValue.name.toString();

                                    List<DatumEmiBank> a = controller
                                        .emiBankList.value
                                        .where((element) =>
                                            element.name ==
                                            controller.selectedBank.value)
                                        .toList();

                                    controller.bankID.value =
                                        a[0].id!.toString();

                                    controller
                                        .getEmiBankTenureCalculatorListController(
                                            controller.bankID.value, "104");
                                  },
                                  items: controller.emiBankList
                                      .map((DatumEmiBank model) {
                                    return DropdownMenuItem<DatumEmiBank>(
                                      value: model,
                                      child: Container(
                                        width: Get.width * .77,
                                        child: ListTile(
                                          leading: model.logo != null
                                              ? Image.network(
                                                  "https://shl.com.bd/public/uploads/bank-logo/${model.logo!}",
                                                  width: 30,
                                                  height: 30,
                                                )
                                              : Container(),
                                          title: Text(model.name ?? ''),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),

                            SizedBox(
                              height: 8,
                            ),
                            Text(
                              'Tenure Period'.tr,
                              style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Container(
                              height:  Get.height*.18,
                              decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: controller.loadTenure.value == true
                                    ? SizedBox(child: Ui.customLoader())
                                    :controller.emiBankCalculatorTenureList.isEmpty? Text('No Data'): Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: controller.loadTenure.value
                                      ? Center(child: CircularProgressIndicator())
                                      : GridView.builder(
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 6,  // Set number of columns
                                      crossAxisSpacing: 8,  // Space between columns
                                      mainAxisSpacing: 8,  // Space between rows
                                    ),
                                    itemCount: controller.emiBankCalculatorTenureList.length,
                                    itemBuilder: (context, index) {
                                      final item = controller.emiBankCalculatorTenureList[index];
                                      return Obx(
                                        () {
                                          return GestureDetector(
                                            onTap: () {
                                              controller.selectedTenure.value = item.tenure!.toString();

                                              // Find the corresponding tenure from the list
                                              List<DatumTenureCal> a = controller.emiBankCalculatorTenureList
                                                  .where((element) =>
                                              element.tenure.toString() == item.tenure!.toString())
                                                  .toList();

                                              if (a.isNotEmpty) {

                                                controller.tenureID.value = a[0].id!.toString();

                                                controller.tenureRate.value =a[0].totalCharge == null? '0.0': a[0].totalCharge!.toString();
                                              }
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: Colors.grey,
                                                ),
                                                color: controller.selectedTenure.value == item.tenure!.toString()
                                                    ? Colors.blue.shade100
                                                    : Colors.white,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  item.tenure!.toString(),
                                                  style: TextStyle(
                                                    color: controller.selectedTenure.value == item.tenure!.toString()
                                                        ? Colors.blue
                                                        : Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),




                            SizedBox(
                              height: 10,
                            ),
                            // controller.selectedBank.value == "The City" ?
                            // Container(
                            //   child: Column(
                            //     children: [
                            //       Text(
                            //         'Select Card'.tr,
                            //         style: TextStyle(
                            //             color: AppColors.primaryColor,
                            //             fontSize: 16,
                            //             fontWeight: FontWeight.bold),
                            //       ),
                            //       SizedBox(
                            //         height: 10,
                            //       ),
                            //
                            //       Container(
                            //         width: _size.width * .43,
                            //         height: _size.height * .08,
                            //         decoration: Ui.getBoxDecoration(
                            //             color: Colors.white, radius: 10),
                            //         child: Padding(
                            //           padding: const EdgeInsets.all(16.0),
                            //           child: DropdownSearch(
                            //             mode: Mode.MENU,
                            //             dropdownSearchDecoration:
                            //             Ui.getInputDecorationWithIcon(
                            //               hintText: 'mastercard',
                            //               // iconData:
                            //               //     CupertinoIcons.location_solid,
                            //             ),
                            //             showSelectedItems: false,
                            //             items: [
                            //               CardModel("mastercard", 1),
                            //               CardModel("visa card", 2),
                            //               CardModel("amex card", 3),
                            //               CardModel("nexus pay", 4),
                            //             ].map((item) => item!.name).toList(),
                            //             onChanged: (input) {},
                            //             selectedItem:
                            //             controller.selectedCard.value,
                            //           ),),),
                            //     ],
                            //   ),
                            // ) : Container(),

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
                            Text("Payment gateway charge bear by".tr),
                            SizedBox(
                              height: 5,
                            ),
                            Container(
                              color: AppColors.themeAppColor.withOpacity(.1),
                              width: Get.width * .9,
                              height: Get.height * .1,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: Get.width * .4,
                                    child: RadioListTile(
                                      title: Text(
                                        "Customer".tr,
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      value: 0,
                                      groupValue: controller
                                          .grpPaymentbearByValueCus.value,
                                      toggleable: true,
                                      onChanged: (value) {
                                        print("hjggh");
                                        //controller.radioSelect.value = "Lead MarketPlaces";
                                        if (controller.grpPaymentbearByValueCus
                                                .value ==
                                            1) {
                                          controller.grpPaymentbearByValueCus
                                              .value = 0;
                                        } else {
                                          controller.grpPaymentbearByValueCus
                                                  .value =
                                              int.parse(value.toString());
                                        }
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    width: Get.width * .4,
                                    child: RadioListTile(
                                      title: Text(
                                        "Merchant".tr,
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      value: 1,
                                      groupValue: controller
                                          .grpPaymentbearByValueCus.value,
                                      toggleable: true,
                                      onChanged: (value) {
                                        print("hjggh");
                                        //controller.radioSelect.value = "Lead MarketPlaces";
                                        if (controller.grpPaymentbearByValueCus
                                                .value ==
                                            1) {
                                          controller.grpPaymentbearByValueCus
                                              .value = 0;
                                        } else {
                                          controller.grpPaymentbearByValueCus
                                                  .value =
                                              int.parse(value.toString());
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text("Emi charge bear by".tr),
                            SizedBox(
                              height: 5,
                            ),
                            Container(
                              color: AppColors.themeAppColor.withOpacity(.1),
                              width: Get.width * .9,
                              height: Get.height * .09,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: Get.width * .4,
                                    child: RadioListTile(
                                      title: Text(
                                        "Customer".tr,
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      value: 0,
                                      groupValue:
                                          controller.grpChargeBeer.value,
                                      toggleable: true,
                                      onChanged: (value) {
                                        print("hjggh");
                                        //controller.radioSelect.value = "Lead MarketPlaces";
                                        if (controller.grpChargeBeer.value ==
                                            1) {
                                          controller.grpChargeBeer.value = 0;
                                        } else {
                                          controller.grpChargeBeer.value =
                                              int.parse(value.toString());
                                        }
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    width: Get.width * .4,
                                    child: RadioListTile(
                                      title: Text(
                                        "Merchant".tr,
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      value: 1,
                                      groupValue:
                                          controller.grpChargeBeer.value,
                                      toggleable: true,
                                      onChanged: (value) {
                                        print("hjggh");
                                        //controller.radioSelect.value = "Lead MarketPlaces";
                                        if (controller.grpChargeBeer.value ==
                                            1) {
                                          controller.grpChargeBeer.value = 0;
                                        } else {
                                          controller.grpChargeBeer.value =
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
                SizedBox(
                  height: 40,
                ),
                BlockButtonWidget(
                  onPressed: () {
                    if (controller.amountController.value.text.isEmpty) {
                      Get.showSnackbar(Ui.ErrorSnackBar(
                          message: "Please give an amount", title: 'Error'.tr));
                    } else if (controller.bankID.value.isEmpty) {
                      Get.showSnackbar(Ui.ErrorSnackBar(
                          message: "Please select a bank", title: 'Error'.tr));
                    } else if (controller.tenureID.value.isEmpty) {
                      Get.showSnackbar(Ui.ErrorSnackBar(
                          message: "Please select tenure period",
                          title: 'Error'.tr));
                    }else if(int.parse(controller.amountController.value.text) < 4999){
                      Get.showSnackbar(Ui.ErrorSnackBar(
                          message: "Anount can not be less than 5000 taka.",
                          title: 'Error'.tr));
                    } else {
                      controller.creatEmiCalculatorController();
                    }

                    // controller.getPaymentCollectionUrl(false);
                  },
                  color: AppColors.themeAppColor,
                  text: controller.loadCreate.value == true ? CircularProgressIndicator(): Text(
                    "Collect EMI".tr,
                    style: Get.textTheme.bodyMedium!
                        .merge(const TextStyle(color: Colors.white)),
                  ),
                ).paddingSymmetric(vertical: 10, horizontal: 20),
              ],
            ),
          ),
        );
      }),
    );
  }
}
