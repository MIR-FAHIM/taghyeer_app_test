import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/home/controllers/home_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';

import '../controllers/recharge_controller.dart';
import 'package:intl/intl.dart';

class RechargeFailedGatewayView extends GetView<RechargeController> {
  final _size = Get.size;

  String formatCurrency(double amount) {
    final formatter = NumberFormat.currency(symbol: '৳', decimalDigits: 2);
    return formatter.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
    var statusCode = Get.arguments['status_code'];
    var result = Get.arguments['result'];
    var message = Get.arguments['message'];
    var amount = Get.arguments['amount'];
    var simOperator = Get.arguments['simOperator'];
    var number = Get.arguments['number'];
    var numberType = Get.arguments['number_type'];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.themeAppColor,
        centerTitle: true,
        elevation: 0,
        title: Text('Mobile Recharge'.tr),
      ),
      body: Obx(() {
        double balance = double.tryParse(homeController.balance.value.toString()) ?? 0.0;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            children: [
              Icon(Icons.error_outline, color: AppColors.redTextColor, size: 80),
              SizedBox(height: 20),
              Text(
                "Recharge Failed",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              Text(
                message,
                style: TextStyle(fontSize: 18, color: AppColors.redTextColor),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Text(
                "Don't worry, the amount has been refunded to your account.",
                style: TextStyle(fontSize: 16, color: Colors.black87),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Column(
                  children: [
                    Text(
                      "Current Balance",
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    SizedBox(height: 8),
                    Text(
                      formatCurrency(balance),
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              BlockButtonWidget(
                onPressed: () {
                  controller.tryRechargeAgain(
                    amount: amount,
                    simOperatorr: simOperator,
                    number: number,
                    numberType: numberType,
                  );
                },
                color: AppColors.themeAppColor,
                text: Text(
                  "Try Again with Your Balance",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
