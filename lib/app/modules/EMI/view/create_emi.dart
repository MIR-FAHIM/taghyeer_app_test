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
          ],
        ),
      ),
      body: Obx(() {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    // controller.();
                  },
                  child: Container(
                    width: _size.width,
                    height: _size.height * .2,
                    decoration:
                        Ui.getBoxDecoration(color: Colors.white, radius: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Center(
                          child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Container(
                            padding: const EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
                            margin: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(color: const Color(0xFF652981).withOpacity(0.2), blurRadius: 2, offset: const Offset(0, 2)),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  "EMI Amount".tr,
                                  style: Get.textTheme.bodyText1,
                                  textAlign: TextAlign.start,
                                ),
                                TextFormField(
                                  controller: controller.amountController.value,
                                  keyboardType: TextInputType.text,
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
                              ],
                            ),
                          ),
                          // SizedBox(height: 5,),
                          // Container(
                          //   width: _size.width *.5,
                          //   child: Row(
                          //     children: List.generate(150~/2, (index) => Expanded(
                          //       child: Container(
                          //         color: index%2==0?Colors.transparent
                          //             :Colors.grey,
                          //         height: 2,
                          //       ),
                          //     )),
                          //   ),
                          // ),
                        ],
                      )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Select Bank',
                  style: TextStyle(color: AppColors.primaryColor, fontSize: 14, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  width: _size.width,
                  height: _size.height * .08,
                  decoration:
                      Ui.getBoxDecoration(color: Colors.white, radius: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: DropdownSearch(
                      mode: Mode.MENU,
                      dropdownSearchDecoration: Ui.getInputDecorationWithIcon(
                        hintText: 'Bank Name',
                        // iconData:
                        //     CupertinoIcons.location_solid,
                      ),
                      showSelectedItems: true,

                      items: controller.emiBankList.value
                          .map((item) => item!.name)
                          .toList(),
                      onChanged: (input) {
                        controller.selectedBank.value = input.toString();

                        List<DatumEmiBank> a = controller.emiBankList.value
                            .where((element) =>
                                element.name == controller.selectedBank.value)
                            .toList();

                        controller.bankID.value = a[0].id!.toString();

                        controller.getEmiBankTenureListController(
                            controller.bankID.value);
                      },
                      selectedItem: controller.selectedBank.value,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  width: _size.width,
                  height: _size.height * .4,
                  decoration:
                      Ui.getBoxDecoration(color: Colors.white, radius: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tenure Period',
                            style: TextStyle(color: Colors.black, fontSize: 14),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            height: 60,
                            child: DropdownSearch(
                              mode: Mode.MENU,
                              dropdownSearchDecoration: InputDecoration(
                                hintText: "Select Tenure",
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Colors.black54, width: 1.0),
                                ),
                              ),
                              showSelectedItems: true,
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

                                controller.tenureID.value = a[0].id!.toString();

                                controller.getEmiBankRateController();
                              },
                              selectedItem: controller.selectedTenure.value,
                            ),
                          ),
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
                            height: 20,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Interest Rate',
                                style: TextStyle(
                                    color: Colors.black, fontSize: 14),
                              ),
                              Container(
                                width: 80,
                                height: 50,
                                decoration: Ui.getBoxDecoration(
                                    color: Colors.white, radius: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Center(
                                    child: Text(
                                      "${controller.rate.value.toString()} %",
                                      style: TextStyle(
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Slider(
                            min: 0.0,
                            max: 30.0,
                            value: controller.rate.value,
                            onChanged: (value) {
                              //  controller.rate.value = value;
                            },
                          )
                        ]),
                  ),
                ),
                BlockButtonWidget(
                  onPressed: () {
                    controller.calculateEmiController();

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
