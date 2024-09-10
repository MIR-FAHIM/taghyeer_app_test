import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/models/notification_model.dart';
import 'package:paystation/app/models/transaction_inbox_model.dart';
import 'package:paystation/app/models/transaction_report_model.dart';
import 'package:paystation/app/models/transaction_type_model.dart';
import 'package:paystation/app/modules/inbox/widgets/notification_widget.dart';
import 'package:paystation/app/modules/inbox/widgets/transactions_widget.dart';
import 'package:paystation/app/modules/notification_list/repo/notification_repository.dart';
import 'package:paystation/common/ui.dart';

class InboxController extends GetxController {
  //TODO: Implement InboxController

  final selectedIndex = 0.obs;
  final notifications = NotificationModel().obs;
  final notificationLoaded = false.obs;

  final transactionType = <TransactionTypeModel>[].obs;
  final transactionLoaded = false.obs;

  final transactionReport = <TransactionReportModel>{}.obs;

  final inboxTransactionData = InboxTransactionModel().obs;
  final transactionReportLoaded = false.obs;

  final selectedType = 0.obs;

  final fromDate = ''.obs;
  final toDate = ''.obs;

  final pages = [NotificationWidget(), TransactionWidget()].obs;
  @override
  void onInit() {
    //await getNotifications();
    getTransactionTypes();
    super.onInit();
  }

  getNotifications() async {
    notificationLoaded.value = false;
    NotificationRepository().getNotifications().then((resp) {
      if (resp.result == 'success') {
        notifications.value = resp;
      }
      notificationLoaded.value = true;
    });
  }

  getTransactionTypes() async {
    transactionLoaded.value = false;
    NotificationRepository().gettransactionType().then((resp) {
      transactionType.value = resp;
      transactionLoaded.value = true;
      getTransactionReport();
    }).catchError((onError) {
      transactionLoaded.value = true;
      print('InboxController.getTransactionTypes:${onError}');
    });
  }

  getTransactionReport({String type = '0', String from = '0', String to = '0', bool fromInbox = false}) async {
    if (fromInbox) {
      transactionReportLoaded.value = true;
      Ui.customLoaderDialog();
    } else {
      transactionReportLoaded.value = false;
    }

    NotificationRepository().getTransactionReportForInbox(type: type, from: fromDate.value, to: toDate.value).then((resp) {
      if (fromInbox) {
        Get.back();
      }

      if (resp['result'] == 'success') {
        inboxTransactionData.value = InboxTransactionModel.fromJson(resp);
      } else {
        inboxTransactionData.value = InboxTransactionModel.fromJson({"result": "success", "data": []});
      }

      print('tesssssssssssss : ${inboxTransactionData.value.data!.length}');
      transactionReportLoaded.value = true;
    }).catchError((onError) {
      inboxTransactionData.value = InboxTransactionModel.fromJson({"result": "success", "data": []});
      if (fromInbox) {
        Get.back();
      }
      throw (onError);
    });
  }

  Future selectDate(String type) async {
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
      getTransactionReport(type: selectedType.value.toString(), fromInbox: true);
    } else {
      toDate.value = DateFormat('yyyy-MM-dd').format(selectedDate);
      getTransactionReport(type: selectedType.value.toString(), fromInbox: true);
    }
  }
}
