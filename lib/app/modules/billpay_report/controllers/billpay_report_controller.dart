import 'package:get/get.dart';
import 'package:paystation/app/models/billpayhistorymodel.dart';
import 'package:paystation/app/modules/billpay_report/controllers/interface.dart';
import 'package:paystation/app/modules/billpay_report/repo/bill_pay_report_repo.dart';
import 'package:paystation/app/modules/billpay_report/repo/interface.dart';

class BillpayReportController extends GetxController implements BillpayReportControllerInterface {
  //TODO: Implement BillpayReportController
  final BillPayReportRepoInterface _billPayReportRepoInterface = BillPayReportRepo();
  final billReport = BillPayHistory().obs;
  final billReportLoaded = false.obs;
  @override
  void onInit() {
    getBillHistory();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  getBillHistory() async {
    _billPayReportRepoInterface.getBillHistory().then((resp) {
      billReport.value = resp;
      billReportLoaded.value = true;
    });
  }
}
