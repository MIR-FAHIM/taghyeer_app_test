import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/pgw_payment_history_model.dart';
import 'package:paystation/app/models/transaction_report_model.dart';
import 'package:paystation/app/modules/auth/login/repo/auth_repositories.dart';
import 'package:paystation/app/modules/notification_list/repo/notification_repository.dart';
import 'package:paystation/app/repositories/bill_payment_repository.dart';
import 'package:paystation/app/services/auth_service.dart';

class TransactionHistoryController extends GetxController {
  //TODO: Implement TransactionHistoryController

  final count = 0.obs;
  final isLoad = false.obs;
  final searchKey = ''.obs;
  final transactionReport = <TransactionReportModel>[].obs;
  final pgwHis = <DatumHis>[].obs;
  final transactionReportLoaded = false.obs;
  @override
  void onInit() {
    // getTransactionReport();

    getPgwHistory();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getTransactionReport({String type = '14'}) async {
    transactionReportLoaded.value = false;
    NotificationRepository().gettransactionReport(type: type).then((resp) {
      transactionReport.value = resp;
      transactionReportLoaded.value = true;
    });
  }


  getPgwHistory() async {
    isLoad.value = true;
    BillPaymentRepository().getMerchantPaymentPGwhistory(Get.find<AuthService>().currentUser.value.customerCode).then((resp) {
    print("my pgw history is $resp");
    if(resp['status'] == 'success'){
      PgwPaymentModel model = PgwPaymentModel.fromJson(resp);
      pgwHis.value = model.data!;
      isLoad.value = false;
    }else{
      print("my pgw history failed");
      isLoad.value = false;
    }

    });
  }
}
