import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/emi/emi_calculator_model.dart';
import 'package:paystation/app/modules/EMI/controller/emi_controller.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';
import 'package:flutter/cupertino.dart';
import '../../global_widgets/block_button_widget.dart';
import 'chart_circular.dart';

class EMIDetails extends GetView<EMIController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    EmiCalculatorModel data = Get.arguments[0];
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,  
            centerTitle: true,
            title: Text('EMI Details'.tr),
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
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    // controller.();
                  },
                  child: Container(
                    width: _size.width,
                    height: _size.height * .4,
                    decoration:
                        Ui.getBoxDecoration(color: Colors.white, radius: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Center(
                          child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                              height: 120,
                              width: 120,
                              child: ChartBalanceBoard()),
                          SizedBox(
                            height: 40,
                          ),
                          Container(
                            width: _size.width * .9,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 5,
                                          backgroundColor:
                                              AppColors.primaryColor,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          'Principle Amount',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      data.data!.amountOne!
                                          .toString(),
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primaryColor),
                                    ),
                                    SizedBox(height:10),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 5,
                                          backgroundColor:
                                          AppColors.primaryColor,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          'Bank',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                    Text(

                                      controller.selectedBank.value,

                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primaryColor),
                                    ),
                                  ],
                                ),
                                Container(
                                  height: 50,
                                  width: 2,
                                  color: Colors.grey,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 5,
                                          backgroundColor: Colors.blue,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          'Tenure',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      "${controller.selectedTenure.value} Months",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primaryColor),
                                    ),
                                    SizedBox(height:10),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 5,
                                          backgroundColor: Colors.blue,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          'Interest',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      double.parse(data.data!.interest).toStringAsFixed(2),
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primaryColor),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          SizedBox(
                            height: 5,
                          ),
                        ],
                      )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),

                Text(
                  "Name".tr,
                  style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
                TextFormField(
                  controller: controller.cusNameController.value,
                  keyboardType: TextInputType.text,
                  style: Get.textTheme.bodyMedium,
                  obscureText: false,
                  textAlign: TextAlign.start,
                  cursorColor:  AppColors.themeAppColor,
                    decoration:InputDecoration(

                      hintText: 'Customer Name'.tr,
                    )
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  "Mobile".tr,
                  style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
                TextFormField(
                  controller: controller.cusMobileController.value,
                  keyboardType: TextInputType.number,
                  style: Get.textTheme.bodyMedium,
                  obscureText: false,
                  textAlign: TextAlign.start,
                  cursorColor:  AppColors.themeAppColor,
                  decoration:InputDecoration(

                    hintText: 'Customer Mobile'.tr,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  "Email".tr,
                  style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
                TextFormField(
                  controller: controller.cusEmailController.value,
                  keyboardType: TextInputType.text,
                  style: Get.textTheme.bodyMedium,
                  obscureText: false,
                  textAlign: TextAlign.start,
                  cursorColor:  AppColors.themeAppColor,
                  decoration:InputDecoration(

                    hintText: 'Customer Email'.tr,
                  )
                ),

                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Obx(
                   () {
                        return BlockButtonWidget(
                          width: Get.width *.4 ,
                          onPressed: () {
                            print("dfadaksd");

                            controller.shareEmiLink(
                              totalCalculatedAmount: data.data!.totalPayableAmount!,
                              amount: data.data!.amountOne!, emiRate: data.data!.emiRate!,
                              gwCharge: data.data!.totalPgCharge,);
                          },
                          color:  AppColors.themeAppColor,
                          text:  controller.buttonClick.value == true?
                          CircularProgressIndicator(
                            color: Colors.white,
                              strokeWidth:2,
                          )
                              : Text(
                            "Share Link".tr,
                            style: Get.textTheme.bodyMedium!.merge(
                                const TextStyle(color: Colors.white,fontSize: 12)),
                          ),
                        ).paddingSymmetric(vertical: 5, horizontal: 10);
                      }
                    ),
                    Obx(
                      () {
                        return BlockButtonWidget(
                          width: Get.width *.4 ,
                          onPressed: () {
                            print("copy emi link calling");

                            controller.copyEmiLink(
                              totalCalculatedAmount: data.data!.totalPayableAmount!,
                              amount: data.data!.amountOne!, emiRate: data.data!.emiRate!,
                              gwCharge: data.data!.totalPgCharge,);
                          },
                          color:  AppColors.themeAppColor,
                          text:controller.copyEmibuttonClick.value == true?
                          CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth:2,
                          )
                              :  Text(
                            "Copy Link".tr,
                            style: Get.textTheme.bodyMedium!.merge(
                                const TextStyle(color: Colors.white,fontSize: 12)),
                          ),
                        ).paddingSymmetric(vertical: 5, horizontal: 10);
                      }
                    ),
                  ],
                ),

                // BlockButtonWidget(
                //   onPressed: () {
                //
                //
                //     controller.shareEmiLink(amount: data.data!.amountOne!, emiRate: data.data!.emiRate!,
                //         gwCharge: data.data!.totalPgCharge,
                //     );
                //
                //     // controller.getPaymentCollectionUrl(false);
                //   },
                //   color: const AppColors.themeAppColor,
                //   text: Text(
                //     "Share EMI Link".tr,
                //     style: Get.textTheme.bodyMedium!
                //         .merge(const TextStyle(color: Colors.white)),
                //   ),
                // ).paddingSymmetric(vertical: 10, horizontal: 20),

              ],
            ),
          ),
        ));
  }
}
