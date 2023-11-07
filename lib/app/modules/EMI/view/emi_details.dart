import 'dart:ui';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/EMI/controller/emi_controller.dart';
import 'package:paystation/app/modules/global_widgets/square_card_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';


import 'package:flutter/cupertino.dart';

import '../../../models/emi/emi_calculate_model.dart';
import '../../bank_information/widgets/bank.dart';
import '../../global_widgets/block_button_widget.dart';
import 'chart_circular.dart';

class EMIDetails extends GetView<EMIController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    EmiBankCalculateModel data = Get.arguments[0];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          backgroundColor: Color(0xFF652981),
          centerTitle: true,
          title: Text('EMI Details'.tr),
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
      body:
             SingleChildScrollView(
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
                        height: _size.height *.4,
                        decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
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

                                  SizedBox(height: 40,),
                                  Container(
                                    width: _size.width*.7,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        Column(
                                          children: [
                                            Row(
                                              children: [
                                                CircleAvatar(radius: 5,backgroundColor: AppColors.primaryColor,),
                                                SizedBox(width: 5,),
                                                Text(
                                                  'Principle Amount',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.normal,
                                                      color: Colors.black54

                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              data.data!.principleAmountMonthly!.toString(),
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.primaryColor

                                              ),
                                            ),
                                            Text(
                                              '(Monthly)',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.normal,
                                                  color:Colors.grey

                                              ),
                                            ),
                                          ],
                                        ),
                                        Container(height: 50,width: 2,
                                          color: Colors.grey,),
                                        Column(
                                          children: [
                                            Row(
                                              children: [
                                                CircleAvatar(radius: 5,backgroundColor: Colors.blue,),
                                                SizedBox(width: 5,),
                                                Text(
                                                  'Total Payable',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.normal,
                                                      color: Colors.black54

                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              data.data!.emiMonthly!.toString(),
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.primaryColor

                                              ),
                                            ),
                                            Text(
                                              '(Monthly)',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.normal,
                                                  color:Colors.grey

                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: 5,),

                                ],
                              )),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: _size.width,
                      height: _size.height *.08,
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(.3),
                        borderRadius: BorderRadius.all(Radius.circular( 10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child:   Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Tenure Period',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color:Colors.black54

                              ),
                            ),
                            Text(
                              data.data!.tenure!,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color:Colors.black

                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: _size.width,
                      height: _size.height *.08,
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(.3),
                        borderRadius: BorderRadius.all(Radius.circular( 10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child:   Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Principle Amount',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color:Colors.black54

                              ),
                            ),
                            Text(
                              data.data!.principleAmount.toString(),
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color:Colors.black

                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: _size.width,
                      height: _size.height *.08,
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(.3),
                        borderRadius: BorderRadius.all(Radius.circular( 10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child:   Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Interest Rate',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color:Colors.black54

                              ),
                            ),
                            Text(
                              data.data!.rate,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color:Colors.black

                              ),
                            ),
                          ],
                        ),
                      ),
                    ),


                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: _size.width,
                      height: _size.height *.08,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLightColor,
                        borderRadius: BorderRadius.all(Radius.circular( 10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child:   Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Amount',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color:Colors.black54

                              ),
                            ),
                            Text(
                              data.data!.totalAmount,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color:Colors.green

                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Obx(() {
                      return Padding(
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
                      );
                    }),
                    BlockButtonWidget(
                      onPressed: () {
                         controller.principle_amount.value = data.data!.principleAmount ;
                         controller.rateModel.value =data.data!.rate;
                         controller.interest.value =data.data!.interest;
                         controller.principle_amount_monthly.value =data.data!.principleAmountMonthly;
                         controller.interest_monthly.value =data.data!.interestMonthly;
                         controller.intMonthly.value =data.data!.interestMonthly;
                         controller.total_amount.value =data.data!.totalAmount;

                        controller.emiPayLinkController();

                       // controller.getPaymentCollectionUrl(false);
                      },
                      color: const Color(0xFF652981),
                      text: Text(
                        "Apply".tr,
                        style: Get.textTheme.headline6!.merge(const TextStyle(color: Colors.white)),
                      ),
                    ).paddingSymmetric(vertical: 10, horizontal: 20),
                  ],
                ),
              ),
            )

    );
  }
}
