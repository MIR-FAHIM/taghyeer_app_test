import 'package:flutter/src/material/date_picker.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/models/daily_report_model.dart';
import 'package:paystation/app/models/report/detail_report_table_model.dart';
import 'package:paystation/app/modules/daily_report/controllers/interface.dart';
import 'package:paystation/app/modules/daily_report/repo/daily_report.dart';
import 'package:paystation/app/modules/daily_report/repo/interface.dart';

class DailyReportController extends GetxController implements DailyReportControllerInterface {
  //TODO: Implement DailyReportController

  final DailyReportRepoInterface _dailyReportRepoInterface = DailyReportRepo();
  final count = 0.obs;
  final fromDate = ''.obs;
  final toDate = ''.obs;
  final tableView = false.obs;
  final dailyReport = [].obs;
  final reportDetailTable = <DatumTable>[].obs;
  final dailyReportDetails = DailyReportModel().obs;
  final dailyReportLoaded = false.obs;
  final dateTime = '0'.obs;
  @override
  Future<void> onInit() async {
    dateTime.value = DateFormat('yyyy-MM-dd').format(DateTime.now());
    fromDate.value = dateTime.value;
    toDate.value = dateTime.value;
    await getDailyReport();
    getReportDetailController();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  getDailyReport() async {
    _dailyReportRepoInterface.getDailyReports(date: dateTime.value).then((resp) {
      if (resp.result == 'success') {
        dailyReportDetails.value = resp;
        dailyReport.value = [
          {'title': 'Opening Balance'.tr, 'balance': dailyReportDetails.value.openingBalance, },
          {'title': 'Payment Collection'.tr, 'balance': dailyReportDetails.value.paymentCollection},
          {'title': 'Recharge Commission'.tr, 'balance': dailyReportDetails.value.rechargeCommission},
          {'title': 'Otf Commission'.tr, 'balance': dailyReportDetails.value.otfCommission},
          {'title': 'Total Credit'.tr, 'balance': dailyReportDetails.value.totalCredit},
          {'title': 'Recharge Amount'.tr, 'balance': dailyReportDetails.value.rechargeAmount},
          {'title': 'Bill Payment'.tr, 'balance': dailyReportDetails.value.billPayment},
          {'title': 'Ticket Purchase'.tr, 'balance': dailyReportDetails.value.ticketPurchase},
          {'title': 'Service Charge'.tr, 'balance': dailyReportDetails.value.serviceCharge},
          {'title': 'Withdraw Amount'.tr, 'balance': dailyReportDetails.value.withdrawAmount},
          {'title': 'Total Debit'.tr, 'balance': dailyReportDetails.value.totalDebit},
          {'title': 'Closing Balance'.tr, 'balance': dailyReportDetails.value.closingBalance},
        ];

        dailyReportLoaded.value = true;
      }
    });
  }
  getReportDetailController() async {
    _dailyReportRepoInterface.reportDetail(fromDate.value, toDate.value).then((resp) {
      print("resp");


        final detailreportModel = DetailReportTableModel.fromJson(resp);
        reportDetailTable.value =detailreportModel.data!;



    });
  }
  Future selectDateRange(String type) async {
    DateTime selectedDate = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate, // Refer step 1
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate) selectedDate = picked;

    ///2022-03-25
    if (type == 'from') {

      fromDate.value = DateFormat('yyyy-MM-dd').format(selectedDate);
      getReportDetailController();
    } else {
      toDate.value = DateFormat('yyyy-MM-dd').format(selectedDate);
      getReportDetailController();
    }
  }
  @override
  Future selectDate() async {
    DateTime selectedDate = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate, // Refer step 1
      firstDate: DateTime(1950),
      lastDate: DateTime(2023),
    );
    if (picked != null && picked != selectedDate) selectedDate = picked;

    ///2022-03-25
    dateTime.value = DateFormat('yyyy-MM-dd').format(selectedDate);
    dateTime.update((val) {});
    print(DateFormat('yyyy-MM-dd').format(selectedDate));
    getDailyReport();
  }
}
