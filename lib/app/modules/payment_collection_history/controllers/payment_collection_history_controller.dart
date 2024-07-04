import 'package:get/get.dart';
import 'package:paystation/app/models/payment_collection_history_model.dart';
import 'package:paystation/app/models/recharge_report_model.dart';
import 'package:paystation/app/modules/payment_collection/repo/payment_collection.dart';
import 'package:paystation/app/modules/payment_collection_history/repo/payment_collection_His.dart';
import 'package:paystation/app/modules/recharge/repo/recharge_repository.dart';
import 'package:paystation/common/ui.dart';

class PaymentCollectionHistoryController extends GetxController {
  //TODO: Implement PaymentCollectionHistoryController

  final paymentReport = PaymentCollectionHistoryModel().obs;
  final paymentReportLoaded = true.obs;
  final searchString = "".obs;
  final number = ''.obs;
  @override
  void onInit() {
    getReportAll();

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }
  List<PaymentCollectionHistoryData> get filteredPaymentHistory {
    return paymentReport.value.data!.where((data) {
      final name = data.custPhone;

      final searchTerm = searchString.value;

        return name!.contains(searchTerm);

    }).toList();
  }
  void setSearchText(String text) {
    searchString.value = text;
  }
  getReport(String number) async {
    paymentReportLoaded.value = false;
    PaymentCollectionHisRepository().getReports(searchValue: number).then((resp) {
      if (resp['result'] != 'failed') {
        paymentReport.value = PaymentCollectionHistoryModel.fromJson(resp);
      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(message: 'No data found for this number $number'.tr, title: 'Error'.tr));
      }
      paymentReportLoaded.value = true;
    }).catchError((onError) {
      paymentReportLoaded.value = true;
    });
  }

  getReportAll() async {
    paymentReportLoaded.value = false;
    PaymentCollectionRepository().getReports().then((resp) {
      paymentReport.value = PaymentCollectionHistoryModel.fromJson(resp);
      paymentReportLoaded.value = true;
    });
  }
}
