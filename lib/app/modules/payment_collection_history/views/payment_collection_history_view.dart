import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/helper.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/payment_collection_history_controller.dart';

class PaymentCollectionHistoryView extends GetView<PaymentCollectionHistoryController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:  AppColors.themeAppColor,
        title: Text('Payment Collection History'.tr),
        centerTitle: true,
      ),
      body: Obx(
        () {
          return SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      elevation: 5,
                      child: Container(
                        height: size.width * .3,
                        width: size.width,
                        child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Mobile Number'.tr,
                                    style: const TextStyle(
                                      fontSize: 16,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left: 35.0, top: 10),
                                        child: Row(
                                          children: [
                                            Image.asset(
                                              'assets/images/user.png',
                                              height: 50,
                                              width: 50,
                                              color:  AppColors.themeAppColor,
                                            ),
                                            Container(
                                              width: size.width * .5,
                                              child: TextFormField(
                                                keyboardType: TextInputType.phone,
                                                initialValue: controller.number.value,
                                                onChanged: (input) {
                                                  controller.setSearchText(input);
                                                },
                                                validator: (input) => input!.length < 11 ? 'Please provide valid phone number' : null,
                                                style:  TextStyle(
                                                  fontSize: 20.0,
                                                  color:  AppColors.themeAppColor,
                                                ),
                                                obscureText: false,
                                                textAlign: TextAlign.start,
                                                cursorColor:  AppColors.themeAppColor,
                                                decoration:  InputDecoration(
                                                  hintText: '01xxxxxxxxx',
                                                  hintStyle: TextStyle(
                                                    fontSize: 20,
                                                    color: Colors.grey,
                                                  ),
                                                  focusColor: AppColors.themeAppColor,
                                                  border: OutlineInputBorder(borderSide: BorderSide.none),
                                                  focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                                                  enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            )),
                      ),
                    ),
                  ),
                  Obx(() {
                    if (controller.paymentReportLoaded.isTrue) {
                      return Column(
                        children: List.generate(controller.filteredPaymentHistory.length, (index) {
                          var data = controller.filteredPaymentHistory[index];
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Card(
                              elevation: 5,
                              child: Container(
                                height: size.width * 0.23,
                                width: size.width,
                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            children: [
                                              // Container(
                                              //   decoration: BoxDecoration(
                                              //     color: Colors.grey.shade100,
                                              //     borderRadius: BorderRadius.circular(50),
                                              //   ),
                                              //   child: Padding(
                                              //     padding: const EdgeInsets.all(8.0),
                                              //     child: Image.asset(
                                              //       Helper().paymentMethodCheck(controller.paymentReport.value.data![index].paymentMethod!),
                                              //       height: 25,
                                              //       width: 25,
                                              //     ),
                                              //   ),
                                              // ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    data.custName!,
                                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                                                  ),
                                                  Text(
                                                   data.custPhone!,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                  Text(
                                                    data.paymentMethod!,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.bold
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    height: 5,
                                                  ),
                                                  Text(
                                                    data.trxId!,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                  Text(
                                                    data.invoiceNumber!,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: SingleChildScrollView(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                '${DateFormat.yMMMd().format(DateTime.parse(data.trxTime!))} ${DateFormat.jm().format(DateTime.parse(data.trxTime!))}',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Text(
                                                '৳ ${data.amount!}',
                                                style:  TextStyle(
                                                  fontSize: 18,
                                                  color:  AppColors.themeAppColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      );
                    } else {
                      return Container(
                        height: Get.size.width,
                        child: Center(
                          child: Ui.customLoader(),
                        ),
                      );
                    }
                  }),
                ],
              ));
        }
      ),
    );
  }
}
