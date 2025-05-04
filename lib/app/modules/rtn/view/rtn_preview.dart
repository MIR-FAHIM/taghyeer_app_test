
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:paystation/app/modules/rtn/controller/rtn_controller.dart';
import 'package:paystation/app/services/auth_service.dart';
import '../../../../common/Color.dart';
import '../../../routes/app_pages.dart';

class RtnPreview extends GetView<RtnController> {
  @override
  Widget build(BuildContext context) {

    //controller.gateway.value = _code;
    final _size = Get.size;
    return Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(

            centerTitle: true,
            title: Text("RTN Preview".tr),
            elevation: 0,
            leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.arrow_back_ios),
            ),
            // actions: [
            //   IconButton(
            //       onPressed: () {},
            //       icon: Icon(
            //         CupertinoIcons.bell,
            //         color: Colors.white70,
            //       )),
            // ],
          ),
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Obx(
                  () {
                return Container(
                  // width: _size.width,
                  height: _size.height,
                  child: SingleChildScrollView(
                    child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: 10,
                        ),

                        Stack(
                          children: [
                            Container(
                              height: MediaQuery.of(context).size.height *.25,
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      width: _size.width,
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.green.withOpacity(.8),
                                        borderRadius: const BorderRadius.all(Radius.circular(10)),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            child: Container(
                                              height: _size.height *.17,
                                              width: _size.width ,
                                              //  color: Colors.blue.withOpacity(.5),
                                              child:Padding(
                                                padding: const EdgeInsets.all(8.0),
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Text(
                                                          "Bank",
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.w500,
                                                              color: Colors.white
                                                          ),
                                                        ),
                                                        Text(
                                                          "${controller.bankName.value}",
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              fontWeight: FontWeight.w500,
                                                              color: Colors.white
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                                      children: [
                                                        Text(
                                                          "Mobile Number",
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.w500,
                                                              color: Colors.white
                                                          ),
                                                        ),
                                                        Text(
                                                          "${Get.find<AuthService>().currentUser.value.mobileNumber}",
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              fontWeight: FontWeight.w500,
                                                              color: Colors.white
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                                      children: [
                                                        Text(
                                                          "Distributor Code",
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold,
                                                              color: Colors.white
                                                          ),
                                                        ),
                                                        Container(
                                                          height: Get.height*.04,
                                                          width: Get.width*.3,
                                                          decoration: BoxDecoration(
                                                            border: Border.all(
                                                                color: Colors.black54, width: 1),

                                                            color: Colors.white,
                                                            borderRadius: const BorderRadius.all(Radius.circular(10)),
                                                          ),
                                                          child: Padding(
                                                            padding: const EdgeInsets.all(4.0),
                                                            child: Center(
                                                              child: Text(
                                                                controller.invoiceId.value,
                                                                style: const TextStyle(
                                                                    fontSize: 14,
                                                                    fontWeight: FontWeight.bold,
                                                                    color: Colors.black
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        )

                                                      ],
                                                    ),


                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                                      children: [

                                                        Row(
                                                          children: [
                                                            Text(
                                                              "Charge:",
                                                              style: const TextStyle(
                                                                  fontSize: 14,
                                                                  fontWeight: FontWeight.normal,
                                                                  color: Colors.white
                                                              ),
                                                            ),
                                                            SizedBox(width: 10,),
                                                            controller.bankData["charge"] == null ?
                                                            Text(
                                                              "${controller.bankCharge.value} %",
                                                              style: const TextStyle(
                                                                  fontSize: 16,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Colors.white
                                                              ),
                                                            ):
                                                            Text(
                                                              "${controller.bankData["charge"]}" + " BDT",
                                                              style: const TextStyle(
                                                                  fontSize: 16,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Colors.white
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),


                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),






                                        ],
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),

                          ],
                        ),




                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'To deposit money into your PayPlus account, follow these steps:'.tr,
                                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 20),
                              StepWidget(stepNumber: 1, description: 'Visit your bank and fill out a deposit slip.'.tr),
                              StepWidget(stepNumber: 2, description: 'In the "Account Number" field, enter your PayPlus Agent Account ID.'.tr),
                              StepWidget(stepNumber: 3, description: 'Submit the deposit slip to the bank teller with the deposit amount.'.tr),
                              StepWidget(stepNumber: 4, description: 'Once the bank confirms the deposit, the amount will be added to your PayPlus app account.'.tr),
                              SizedBox(height: 20),
                              Text(
                                'Make sure to keep a copy of the receipt for your records.'.tr,
                                style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                              ),
                            ],
                          ),
                        ),
                        // GestureDetector(
                        //   onTap: (){
                        //     controller.confirmBankPayController();
                        //   },
                        //   child: Padding(
                        //     padding: const EdgeInsets.all(8.0),
                        //     child: Container(
                        //       width: _size.width,
                        //       height: _size.height* .07,
                        //       padding: EdgeInsets.all(8),
                        //       decoration: BoxDecoration(
                        //         color: AppColors.primaryColor,
                        //         borderRadius: const BorderRadius.all(Radius.circular(20)),
                        //       ),
                        //       child: Center(child: Text("Confirm".tr,style: TextStyle(color: Colors.white),))
                        //     ),
                        //   ),
                        // ),
                        // GestureDetector(
                        //   onTap: (){
                        //     Get.toNamed(Routes.Add_Balance_Form_View);
                        //   },
                        //   child: Padding(
                        //     padding: const EdgeInsets.all(8.0),
                        //     child: Container(
                        //         width: _size.width,
                        //         height: _size.height* .07,
                        //         padding: EdgeInsets.all(8),
                        //
                        //         decoration: BoxDecoration(
                        //           color: Colors.white,
                        //           borderRadius: const BorderRadius.all(Radius.circular(20)),
                        //           border: Border.all(
                        //         color: Colors.black54, width: 1),
                        //         ),
                        //         child: Center(child: Text("Cancel".tr,))
                        //     ),
                        //   ),
                        // ),

                        InteractiveViewer(
                          panEnabled: true, // Enable panning
                          minScale: 0.5, // Minimum zoom scale
                          maxScale: 4.0, // Maximum zoom scaleContainer(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(

                                  'Example of Deposit Slip'.tr,
                                  style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.bold),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      width: 1,
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // ID Section
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("Distributor Code: ", style: TextStyle(fontSize: 10)),
                                          Text(
                                            controller.invoiceId.value,
                                            style: TextStyle(fontSize: 10, color: Colors.green, fontWeight: FontWeight.bold),
                                          ),

                                        ],
                                      ),
                                      const SizedBox(height: 12),

                                      // Title Row
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: const [
                                          Text("Bank", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                          Text("DEPOSIT SLIP", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                          Text("Slip Copy", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                      const SizedBox(height: 16),

                                      // Date
                                      const Text("Date", style: TextStyle(fontSize: 10)),
                                      const Divider(thickness: 1, color: Colors.black54),
                                      const SizedBox(height: 8),

                                      // Account Number
                                      const Text("Account Number *", style: TextStyle(fontSize: 10)),
                                      const SizedBox(height: 4),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          border: Border.all(color: Colors.green.withOpacity(0.5), width: 0.5),
                                        ),
                                        child: const Text(
                                          "সার্ভিস হাব লিমিটেড এর একাউন্ট নাম্বার লিখুন",
                                          style: TextStyle(fontSize: 10, color: Colors.green),
                                        ),
                                      ),
                                      const SizedBox(height: 10),

                                      // Account Name
                                      const Text("Account Name *", style: TextStyle(fontSize: 10)),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: const [
                                          Expanded(
                                            child: Text(
                                              "এপ্সে প্রদত্ত কোম্পানীর নাম লিখুন",
                                              style: TextStyle(fontSize: 9, color: Colors.green),
                                            ),
                                          ),
                                          Text("(Service Hub Limited)", style: TextStyle(fontSize: 9, color: Colors.red)),
                                        ],
                                      ),
                                      const Divider(thickness: 1, color: Colors.black54),
                                      const SizedBox(height: 12),

                                      // Tables Row
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          _buildSlipTable(title: 'Bank name & branch'),
                                          _buildSlipTable(title: 'Cash Denomination'),
                                        ],
                                      ),
                                      const SizedBox(height: 12),

                                      // Bottom Form Info
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: const [
                                          Text("Total Amounts (In Word)_____________________   ", style: TextStyle(fontSize: 9)),
                                          SizedBox(height: 4),
                                          Text("Mobile Number______________", style: TextStyle(fontSize: 9)),
                                          SizedBox(height: 8),
                                          Text("Name of Depositor__________________________   ", style: TextStyle(fontSize: 9)),
                                          SizedBox(height: 4),
                                          Text("Sign of Depositor______________", style: TextStyle(fontSize: 9)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              )

                            ],
                          ),
                        ) ,



                      ],
                    ),
                  ),
                );
              }
          ),
        ));
  }
}
Widget _buildSlipTable({required String title}) {
  return Card(
    child: Container(
      width: 150,
      padding: const EdgeInsets.all(8.0),
      child: Table(
        border: TableBorder.all(),
        columnWidths: const {
          0: FlexColumnWidth(),
          1: FlexColumnWidth(),
          2: FlexColumnWidth(),
          3: FlexColumnWidth(),
        },
        children: [
          TableRow(
            decoration: BoxDecoration(color: Colors.grey.shade200),
            children: [
              _tableCell(title, fontSize: 9),
              _tableCell('Cheque', fontSize: 9),
              _tableCell('Tk', fontSize: 9),
              _tableCell('Ps', fontSize: 9),
            ],
          ),
          TableRow(
            children: List.generate(4, (_) => _tableCell(" ", fontSize: 12)),
          ),
        ],
      ),
    ),
  );
}

Widget _tableCell(String text, {double fontSize = 10}) {
  return Padding(
    padding: const EdgeInsets.all(6.0),
    child: Center(
      child: Text(
        text,
        style: TextStyle(fontSize: fontSize, color: Colors.black),
        textAlign: TextAlign.center,
      ),
    ),
  );
}

class StepWidget extends StatelessWidget {
  final int stepNumber;
  final String description;

  const StepWidget({Key? key, required this.stepNumber, required this.description})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$stepNumber.',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            description,
            style: TextStyle(fontSize: 13),
          ),
        ),
      ],
    );
  }
}