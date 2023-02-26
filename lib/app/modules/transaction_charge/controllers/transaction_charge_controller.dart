import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/transaction_verify_payment.dart';
import 'package:paystation/app/modules/transaction_charge/repo/transaction_charge_repository.dart';
import 'package:paystation/common/ui.dart';

class TransactionChargeController extends GetxController {
  //TODO: Implement TransactionChargeController

  final transactionVerifyPayment = <TransactionVerifyPaymentModel>[].obs;
  final transactionVerifyLoaded = false.obs;
  late GlobalKey<FormState> formKey;
  final selectedMethod = TransactionVerifyPaymentModel().obs;
  final txrid = ''.obs;
  @override
  void onInit() {
    super.onInit();
    formKey = GlobalKey<FormState>();
    getPaymentList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  getPaymentList() async {
    TransactionChargeRepository().getTransactionPaymentMethods().then((resp) {
      transactionVerifyPayment.value = resp;
      selectedMethod.value = resp.first;
      transactionVerifyLoaded.value = true;
    });
  }

  verifyTransaction() async {
    if (formKey.currentState!.validate()) {
      Get.focusScope!.unfocus();
      formKey.currentState!.save();
      Ui.customLoaderDialog();
      TransactionChargeRepository().transactionVerify(selectedMethod.value.name ?? '', txrid.value).then((resp) {
        Get.back();
        if (resp['result'] == 'success') {
          Get.showSnackbar(Ui.SuccessSnackBar(message: resp['message'], title: 'Success'.tr));
        } else {
          Get.showSnackbar(Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
        }
      });
    }
  }
}
