import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/hotline_model.dart';
import 'package:paystation/app/models/rtn_bank_model.dart';
import 'package:paystation/app/models/rtn_history_model.dart';
import 'package:paystation/app/modules/hotline/repo/hotline_repo.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';

import '../../../models/rtn_merchant_list_model.dart';

class RtnController extends GetxController {
  //TODO: Implement HotlineController
  final bankCharge = ''.obs;

  final bankName = ''.obs;
  final  TextEditingController searchController = TextEditingController();
  final  selectedMerchant = RtnMerchantList().obs;
  final bankData = {}.obs;
  final rtnMerchantList = <RtnMerchantList>[].obs;
  final rtnHistory = <RtnHistoryModel>[].obs;
  final invoiceId = "".obs;
  final selectedMerchantID = "".obs;
  final amount = ''.obs;
  final rtnBankList = <DatumRtn>[].obs;
  @override
  void onInit() {
    getRtnHistory();
    getMerchantList();
    getRtnBankList();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getMerchantList() async {

    print("rtn merchant called+++++++++++++++");

    // curl --location 'https://admin.paystation.com.bd/api/appapi/rtn-merchants' \
    // --header 'token: c5f42e5b-5a2b-46c6-a6f7-9af470b60f9b'
    //M104S6054
    HotLineRepo().getMerchantList().then((resp) {
      print("response of rtn list is $resp" );
      List<RtnMerchantList> modelList = List<RtnMerchantList>.from(
          resp.map((x) => RtnMerchantList.fromJson(x))
      );
      rtnMerchantList.value = modelList;
    });
  }
  getRtnBankList() async {
    HotLineRepo().getRtnBankList().then((resp) {
      print("i am rtn");
      if(resp['result'] == "success"){
        RtnBankListModel model = RtnBankListModel.fromJson(resp);
        rtnBankList.value = model.data!;
        print(rtnBankList.value.length);

        // userData.value.businessType = businessTypes[0].id!.toString();

      }



    });
  }

  getRtnHistory() async {
    HotLineRepo().getRtnHistory().then((resp) {
      print("i am rtn history");
      List<RtnHistoryModel> modelList = List<RtnHistoryModel>.from(
          resp.map((x) => RtnHistoryModel.fromJson(x))
      );
      rtnHistory.value = modelList;


    });
  }
  generateRtnInvoice (merchantId) {
    invoiceId.value = 'M${merchantId}S${Get.find<AuthService>().currentUser.value.customerCode}';
    print("invoice of rtn is ${invoiceId.value}");
    getRtnBankList();

  }
}
