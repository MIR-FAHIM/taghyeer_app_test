import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DueDashboardController extends GetxController {
  // Totals
  var totalDue = 0.0.obs;
  var todayDue = 0.0.obs;

  // Customer data
  var customers = <String>[
    "John Doe",
    "Jane Smith",
    "Alice Johnson",


  ].obs;

  var selectedCustomer = RxnString();

  // Input controllers
  var amountController = TextEditingController().obs;
  var detailsController = TextEditingController().obs;

  var nameController = TextEditingController().obs;
  var mobileController = TextEditingController().obs;
  var emailController = TextEditingController().obs;

  void addDue() {
    if (selectedCustomer.value != null &&
        amountController.value.text.isNotEmpty) {
      final amount = double.tryParse(amountController.value.text) ?? 0.0;
      totalDue.value += amount;
      todayDue.value += amount;

      amountController.value.clear();
      detailsController.value.clear();

      Get.snackbar("Success", "Due added for ${selectedCustomer.value}");
    } else {
      Get.snackbar("Error", "Please select a customer and enter amount.");
    }
  }

  void addNewCustomer(String name, String mobile, String email) {
    if (name.isNotEmpty && !customers.contains(name)) {
      customers.add(name);
      Get.back(); // Close dialog
      Get.snackbar("Customer Added", "$name has been added.");
    } else {
      Get.snackbar("Error", "Name is required and must be unique.");
    }
  }
}
