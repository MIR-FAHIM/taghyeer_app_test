import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/helper.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/payment_collection_history_controller.dart';

class PaymentCollectionHistoryView extends GetView<PaymentCollectionHistoryController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF652981),
        title: Text('Payment Collection History'.tr),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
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
                                          color: const Color(0xFF652981),
                                        ),
                                        Container(
                                          width: size.width * .5,
                                          child: TextFormField(
                                            keyboardType: TextInputType.phone,
                                            initialValue: controller.number.value,
                                            onChanged: (input) {
                                              controller.number.value = input;
                                            },
                                            validator: (input) => input!.length < 11 ? 'Please provide valid phone number' : null,
                                            style: const TextStyle(
                                              fontSize: 20.0,
                                              color: const Color(0xFF652981),
                                            ),
                                            obscureText: false,
                                            textAlign: TextAlign.start,
                                            cursorColor: const Color(0xFF652981),
                                            decoration: const InputDecoration(
                                              hintText: '01xxxxxxxxx',
                                              hintStyle: TextStyle(
                                                fontSize: 20,
                                                color: Colors.grey,
                                              ),
                                              focusColor: Color(0xFF652981),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                              focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                                              enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Center(
                                    child: IconButton(
                                      onPressed: () {
                                        controller.getReport(controller.number.value);
                                      },
                                      icon: const Icon(
                                        Icons.arrow_forward,
                                        size: 30,
                                        color: Color(0xFF652981),
                                      ),
                                    ),
                                  )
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
                    children: List.generate(controller.paymentReport.value.data!.length, (index) {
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
                                          Container(
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade100,
                                              borderRadius: BorderRadius.circular(50),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Image.asset(
                                                Helper().paymentMethodCheck(controller.paymentReport.value.data![index].paymentMethod!),
                                                height: 25,
                                                width: 25,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                controller.paymentReport.value.data![index].custName!,
                                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                                              ),
                                              Text(
                                                controller.paymentReport.value.data![index].custPhone!,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Text(
                                                controller.paymentReport.value.data![index].trxId!,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                ),
                                              ),
                                              Text(
                                                controller.paymentReport.value.data![index].invoiceNumber!,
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
                                            '${DateFormat.yMMMd().format(DateTime.parse(controller.paymentReport.value.data![index].trxTime!))} ${DateFormat.jm().format(DateTime.parse(controller.paymentReport.value.data![index].trxTime!))}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            '৳ ${controller.paymentReport.value.data![index].amount!}',
                                            style: const TextStyle(
                                              fontSize: 18,
                                              color: const Color(0xFF652981),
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
          )),
    );
  }
}
