import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/mfsPaymentType.dart';
import 'package:paystation/app/models/my_benificiary_model.dart';
import 'package:paystation/app/modules/add_balance/controllers/interface.dart';
import 'package:paystation/app/modules/add_balance/repo/interface.dart';
import 'package:paystation/app/modules/add_balance/repo/mfsPayment_type_repositoy.dart';
import 'package:paystation/app/modules/bank_information/repo/bank_info_repo.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class BenificiaryController extends GetxController {
  //TODO: Implement DailyReportController

  final paymentUrl = ''.obs;
  final paymentURlLoaded = false.obs;
  final benificiaryInfoLoaded = false.obs;
  final transferAmount = TextEditingController().obs;
  final pin = TextEditingController().obs;
  final dailyReportLoaded = false.obs;

  final amount = ''.obs;
  final benificiaryInfoMap = {}.obs;
  final myBenificiaryList = <DatumBeniFi>[].obs;
  final gateway = ''.obs;

  final paymentTypes = <MFSPaymentTypeModel>[].obs;

  @override
  Future<void> onInit() async {
    getMyBenificiaryController();

    // mfsName.value = Get.arguments['name'] ?? "";
    // mfsLogo.value = Get.arguments['images'] ?? "";
    // mfsCode.value = Get.arguments['code'] ?? "";

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  getMyBenificiaryController() async {
    BankInfoRepository().getMyBenificiary().then((resp) {
      print("my benificiary list res is _________________$resp");
      MyBenificiaryListModel model = MyBenificiaryListModel.fromJson(resp);
      myBenificiaryList.value = model.data!;

    });
  }

  getBenificiaryInfoController(mobile) async {
    BankInfoRepository().getBenificiaryInfo(mobile).then((resp) {
      print("my benificiary info+++++ res is $resp _________________");
      benificiaryInfoLoaded.value = true;
      benificiaryInfoMap.value = resp;

    });
  }
  String maskMobile(String number) {
    if (number.length <= 3) return number;
    String last3 = number.substring(number.length - 3);
    String masked = '*' * (number.length - 3);
    return '$masked$last3';
  }
  addBenificiaryInfoController(acc_id) async {

    if(acc_id == Get.find<AuthService>().currentUser.value.customerCode){
      Get.showSnackbar(Ui.ErrorSnackBar(
          message: "You Can not add your account.", title: 'Failed'.tr));
    }else {
      BankInfoRepository().addBenificiaryInfo(acc_id).then((resp) {

        if(resp["result"] == true){
          benificiaryInfoLoaded.value = false;
          getMyBenificiaryController();
          Get.showSnackbar(Ui.SuccessSnackBar(
              message: resp['message'].toString(), title: 'Success'.tr));
        }else{
          benificiaryInfoLoaded.value = false;
          Get.showSnackbar(Ui.ErrorSnackBar(
              message: resp['message'].toString(), title: 'Failed'.tr));
        }
        print("add ___________ benificiary  res is _________________");
      });
    }

  }

  balanceTransferBenificiaryController(acc_id) async {
    Get.back();
    Map data = {
      'amount': transferAmount.value.text,
      'acc_no': acc_id,
      'pin':pin.value.text,
    };
    if(int.parse(transferAmount.value.text) < 0){
      Get.showSnackbar(Ui.ErrorSnackBar(
          message: "You can not add this amount value.", title: 'Failed'.tr));
    }else{
      BankInfoRepository().balanceTransferBenificiary(data).then((resp) {
        print("add ___________ benificiary  res is _________________$resp");
        if(resp["result"] == 'success'){

          Get.showSnackbar(Ui.SuccessSnackBar(
              message: resp['message'].toString(), title: 'Success'.tr));
        }else{

          Get.showSnackbar(Ui.ErrorSnackBar(
              message: resp['message'].toString(), title: 'Failed'.tr));
        }

      });
    }

  }
}
