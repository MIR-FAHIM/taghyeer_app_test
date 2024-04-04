import 'dart:ui';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'package:get/get.dart';
import 'package:paystation/app/models/emi/bank_tenure_model.dart';
import 'package:paystation/app/models/emi/emi_bank_list_model.dart';
import 'package:paystation/app/modules/EMI/controller/emi_controller.dart';
import 'package:paystation/app/modules/EMI/view/chart_circular.dart';
import 'package:paystation/app/modules/global_widgets/square_card_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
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
          backgroundColor: Color(0xFF652981),
          centerTitle: true,
          title: Text('Create EMI'.tr),
          elevation: 0,
          actions: [
            IconButton(
                onPressed: () {
                  Get.toNamed(Routes.Notification_View);
                },
                icon: Icon(
                  CupertinoIcons.bell,
                  color: Colors.white70,
                )),
            IconButton(
                onPressed: () {
                  Get.toNamed(Routes.CALCULATOREMI);
                },
                icon: Icon(
                  Icons.calculate,
                  color: Colors.white70,
                )),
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
                GestureDetector(
                  onTap: () {
                    // controller.();
                  },
                  child: Container(
                    width: _size.width,
                    height: _size.height * .7,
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
                                "EMI Amount".tr,
                                style: TextStyle(
                                    color: AppColors.primaryColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              TextFormField(
                                controller: controller.amountController.value,
                                keyboardType: TextInputType.number,
                                style: Get.textTheme.bodyText2,
                                obscureText: false,
                                textAlign: TextAlign.start,
                                cursorColor: const Color(0xFF652981),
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
                                height: 10,
                              ),
                              Container(
                                width: _size.width,
                                height: _size.height * .08,
                                decoration: Ui.getBoxDecoration(
                                    color: Colors.white, radius: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: DropdownSearch(
                                    mode: Mode.MENU,
                                    dropdownSearchDecoration:
                                        Ui.getInputDecorationWithIcon(
                                      hintText: 'Bank Name',
                                      // iconData:
                                      //     CupertinoIcons.location_solid,
                                    ),
                                    showSelectedItems: true,
                                    items: controller.emiBankList.value
                                        .map((item) => item!.name)
                                        .toList(),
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

                                      controller.getEmiBankTenureListController(
                                          controller.bankID.value);
                                    },
                                    selectedItem: controller.selectedBank.value,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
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
                                height: 60,
                                decoration: Ui.getBoxDecoration(
                                    color: Colors.white, radius: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: DropdownSearch(
                                    mode: Mode.MENU,
                                    showSelectedItems: true,
                                    dropdownSearchDecoration:
                                    Ui.getInputDecorationWithIcon(
                                      hintText: 'Period',
                                      // iconData:
                                      //     CupertinoIcons.location_solid,
                                    ),
                                    items: controller.emiBankTenureList.value
                                        .map((item) => item.tenure)
                                        .toList(),
                                    onChanged: (input) {
                                      controller.selectedTenure.value =
                                          input.toString();

                                      List<DatumTenure> a = controller
                                          .emiBankTenureList.value
                                          .where((element) =>
                                              element.tenure ==
                                              controller.selectedTenure.value)
                                          .toList();

                                      controller.tenureID.value =
                                          a[0].id!.toString();




                                      controller.getEmiBankRateController();
                                    },
                                    selectedItem: controller.selectedTenure.value,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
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

                              Container(
                                width: _size.width * .43,
                                height: _size.height * .08,
                                decoration: Ui.getBoxDecoration(
                                    color: Colors.white, radius: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: DropdownSearch(
                                    mode: Mode.MENU,
                                    dropdownSearchDecoration:
                                    Ui.getInputDecorationWithIcon(
                                      hintText: 'mastercard',
                                      // iconData:
                                      //     CupertinoIcons.location_solid,
                                    ),
                                    showSelectedItems: false,
                                    items: [
                                      CardModel("mastercard", 1),
                                      CardModel("visa card", 2),
                                      CardModel("amex card", 3),
                                      CardModel("nexus pay", 4),
                                    ].map((item) => item!.name).toList(),
                                    onChanged: (input) {},
                                    selectedItem:
                                    controller.selectedCard.value,
                                  ),),),

                              SizedBox(
                                height: 20,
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
                                height: 10,
                              ),
                              // Row(
                              //   mainAxisAlignment:
                              //       MainAxisAlignment.spaceBetween,
                              //   children: [
                              //     Text(
                              //       'Interest Rate',
                              //       style: TextStyle(
                              //           color: AppColors.primaryColor,
                              //           fontSize: 16,
                              //           fontWeight: FontWeight.bold),
                              //     ),
                              //     Container(
                              //       width: 80,
                              //       height: 50,
                              //       decoration: Ui.getBoxDecoration(
                              //           color: AppColors.primaryLightColor,
                              //           radius: 10),
                              //       child: Padding(
                              //         padding: const EdgeInsets.all(10.0),
                              //         child: Center(
                              //           child: Text(
                              //             "${controller.rate.value.toString()} %",
                              //             style: TextStyle(
                              //               color: Colors.black54,
                              //             ),
                              //           ),
                              //         ),
                              //       ),
                              //     ),
                              //   ],
                              // ),
                              SizedBox(
                                height: 5,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: InkWell(
                                  onTap: (){
                                    print("hjggh");
                                  },
                                  child: RadioListTile(
                                    title: Text(
                                      "Charge Applicable" + " ?",
                                      style: TextStyle(fontSize: 18),
                                    ),
                                    value: 1,
                                    groupValue: controller.grpValue.value,

                                    toggleable : true,
                                    onChanged: (value) {
                                      print("hjggh");
                                      //controller.radioSelect.value = "Lead MarketPlaces";
                                      if( controller.grpValue.value == 1){
                                        controller.grpValue.value =0;
                                      }else{
                                        controller.grpValue.value=
                                            int.parse(value.toString());
                                      }


                                    },
                                  ),
                                ),
                              )
                              // Slider(
                              //   min: 0.0,
                              //   max: 30.0,
                              //   value: controller.rate.value,
                              //   onChanged: (value) {
                              //     //  controller.rate.value = value;
                              //   },
                              // ),
                              // SizedBox(
                              //   height: Get.height*.13,
                              //   child: PieChart(
                              //     dataMap: {
                              //       "Principle Amount(${controller.amountController.value.text.isEmpty? 0.0 : double.parse(controller.amountController.value.text)})": controller.amountController.value.text.isEmpty? 0.0 : double.parse(controller.amountController.value.text),
                              //       "Interest Amount(${((controller.rate.value / 100) * double.parse(controller.amountController.value.text.isEmpty? "0.0":controller.amountController.value.text)).toStringAsFixed(2)})":  (controller.rate.value/ 100) * double.parse(controller.amountController.value.text.isEmpty? "0.0":controller.amountController.value.text),
                              //     },
                              //     animationDuration: Duration(milliseconds: 800),
                              //     chartLegendSpacing: 32,
                              //     chartRadius:
                              //         MediaQuery.of(context).size.width / 3.2,
                              //     colorList: [Colors.green.withOpacity(.3),AppColors.primaryColor,],
                              //     initialAngleInDegree: 0,
                              //     chartType: ChartType.ring,
                              //     ringStrokeWidth: 32,
                              //  //   centerText: "HYBRID",
                              //     legendOptions: LegendOptions(
                              //       showLegendsInRow: false,
                              //       legendPosition: LegendPosition.right,
                              //       showLegends: true,
                              //      // legendShape: _BoxShape.circle,
                              //       legendTextStyle: TextStyle(
                              //         fontSize: 12,
                              //         fontWeight: FontWeight.normal,
                              //       ),
                              //     ),
                              //     chartValuesOptions: ChartValuesOptions(
                              //       showChartValueBackground: true,
                              //       showChartValues: false,
                              //
                              //       showChartValuesInPercentage: false,
                              //
                              //       showChartValuesOutside: false,
                              //       decimalPlaces: 1,
                              //     ),
                              //     // gradientList: ---To add gradient colors---
                              //     // emptyColorGradient: ---Empty Color gradient---
                              //   ),
                              // )
                            ],
                          ),
                        ],
                      ),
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
                    } else if(controller.bankID.value.isEmpty){
                      Get.showSnackbar(Ui.ErrorSnackBar(
                          message: "Please select a bank", title: 'Error'.tr));
                    }  else if(controller.tenureID.value.isEmpty){
                      Get.showSnackbar(Ui.ErrorSnackBar(
                          message: "Please select tenure period", title: 'Error'.tr));
                    }
                    else {
                      controller.calculateEmiController();
                    }

                    // controller.getPaymentCollectionUrl(false);
                  },
                  color: const Color(0xFF652981),
                  text: Text(
                    "Calculate EMI".tr,
                    style: Get.textTheme.headline6!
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
