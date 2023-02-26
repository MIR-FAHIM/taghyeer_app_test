import 'package:flutter_share/flutter_share.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/transaction_report_model.dart';
import 'package:paystation/app/modules/payment_collection/widgets/card.dart';
import 'package:paystation/app/modules/payment_collection/widgets/mobile_bank.dart';
import 'package:paystation/app/modules/payment_collection/widgets/net_bank.dart';
import 'package:flutter/material.dart';
import 'package:paystation/app/modules/notification_list/repo/notification_repository.dart';
import 'package:paystation/app/modules/payment_collection/repo/payment_collection.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/ui.dart';

class PaymentCollectionController extends GetxController {
  //TODO: Implement PaymentCollectionController

  late TextEditingController amountController;
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;
  late TextEditingController descController;

  final paymentUrl = ''.obs;
  final paymentURlLoaded = false.obs;

  late GlobalKey<FormState> paymentFormKey;

  late GlobalKey<FormState> paymentFormKeyShare;

  final currentIndex = 0.obs;
  final pages = [MobileBankForPayment(), CardForPayment(), NetBankForPayment()];
  @override
  void onInit() {
    paymentFormKey = GlobalKey<FormState>();
    paymentFormKeyShare = GlobalKey<FormState>();
    amountController = TextEditingController();
    nameController = TextEditingController();
    phoneController = TextEditingController();
    emailController = TextEditingController();
    descController = TextEditingController();
    super.onInit();
  }

  Widget get currentPage => pages[currentIndex.value];

  void changePage(int page) {
    currentIndex.value = page;
  }

  getPaymentCollectionUrl(bool isShare) async {
    if (paymentFormKey.currentState!.validate()) {
      Ui.customLoaderDialog();
      PaymentCollectionRepository()
          .getPaymentCollectionUrl(amountController.text, nameController.text, phoneController.text, emailController.text, descController.text)
          .then((resp) {
        Get.back();
        if (resp['status'] == 'success') {
          paymentUrl.value = resp['payment_url'];
          paymentURlLoaded.value = true;
          refresh();

          if (Uri.parse(paymentUrl.value).isAbsolute) {
            Get.toNamed(Routes.WEBVIEW, arguments: {'paymentURL': paymentUrl.value, 'title': 'Payment Collection'});
          }
        }
      });
    }
  }

  sharePaymentCollectionUrl(bool isShare) async {
    if (paymentFormKeyShare.currentState!.validate()) {
      Ui.customLoaderDialog();
      PaymentCollectionRepository()
          .getPaymentCollectionUrl(amountController.text, nameController.text, phoneController.text, emailController.text, descController.text)
          .then((resp) {
        Get.back();
        if (resp['status'] == 'success') {
          paymentUrl.value = resp['payment_url'];
          paymentURlLoaded.value = true;
          refresh();

          share();
        }
      });
    }
  }

  Future<void> share() async {
    await FlutterShare.share(
      title: 'Payment Collection Link',
      text: 'Payment Collection Link',
      linkUrl: paymentUrl.value,
      chooserTitle: 'Payment Collection Link',
    );
  }

  // Future<void> shareFile() async {
  //   List<dynamic> docs = await DocumentsPicker.pickDocuments;
  //   if (docs == null || docs.isEmpty) return null;
  //
  //   await FlutterShare.shareFile(
  //     title: 'Example share',
  //     text: 'Example share text',
  //     filePath: docs[0] as String,
  //   );
  // }

  @override
  void refresh() {
    // TODO: implement refresh

    descController.clear();
    amountController.clear();
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    super.refresh();
  }
}
