import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/common/Color.dart';

class LearnDue extends GetWidget<DueDashboardController> {
  const LearnDue({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 20,),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        padding: EdgeInsets.all(16),
        height: Get.height * 0.8,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("📊 Dashboard Summary", style: _titleStyle()),
              SizedBox(height: 8),
              _infoRow("1. Payment Link Total Amount Created"),
              _infoRow("2. This is your dashboard where you can see total collected amount by payment gateway."),
              _infoRow("3. Total Due"),
              _infoRow("4. Today’s Due"),

              SizedBox(height: 20),
              Text("📁 Due Report & Filter", style: _titleStyle()),
              SizedBox(height: 8),
              _infoRow("• Filter due data using a date range."),
              _infoRow("• You can also view customer-wise data."),

              SizedBox(height: 20),
              Text("➕ Add Due Panel", style: _titleStyle()),
              SizedBox(height: 8),
              _infoRow("1. Add a new customer with name & mobile (required to send SMS), email is optional."),
              _infoRow("2. Select the customer, enter due amount, write details."),
              _infoRow("3. Click 'Add Due' button."),

              SizedBox(height: 20),
              Text("📨 Sending Due Collection SMS", style: _titleStyle()),
              SizedBox(height: 8),
              _infoRow("• Go to the report section."),
              _infoRow("• Select the due rows you want."),
              _infoRow("• Click send to send SMS with payment link."),
              _infoRow("• When customers pay via the link, you will see the due is collected automatically."),

              SizedBox(height: 30),
              Align(
                alignment: Alignment.center,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  ),
                  onPressed: () => Get.back(),
                  child: Text("Got it", style: TextStyle(color: Colors.white)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  TextStyle _titleStyle() {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: AppColors.primaryColor,
    );
  }

  Widget _infoRow(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• ", style: TextStyle(fontSize: 14)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
