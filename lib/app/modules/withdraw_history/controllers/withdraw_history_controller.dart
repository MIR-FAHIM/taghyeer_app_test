import 'package:get/get.dart';
import 'package:paystation/app/models/withdraw_history_model.dart';
import 'package:paystation/app/modules/withdraw/repo/withdraw_repository.dart';

class WithdrawHistoryController extends GetxController {
  //TODO: Implement WithdrawHistoryController
  final withdrawReport = WithdrawHistoryModel().obs;
  final withdrawReportLoaded = false.obs;

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    getReportAll();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
  getReportAll() async {
    WithdrawRepository().getWithdrawHis().then((resp) {
      if (resp.result == 'success') {
        withdrawReport.value = resp;
      } else {}

      withdrawReportLoaded.value = true;
    }).catchError((onError) {
      withdrawReportLoaded.value = true;
    });
  }
}
