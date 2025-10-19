import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/buysell/due_customer_list_model.dart';
import 'package:paystation/app/models/buysell/due_list_by_date_model.dart';
import 'package:paystation/app/models/buysell/due_list_of_customer_model.dart';
import 'package:paystation/app/models/buysell/due_payment_link_history_model.dart';
import 'package:paystation/app/models/buysell/due_report_model.dart';
import 'package:paystation/app/modules/Due/due_learning.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/payment_collection/repo/payment_collection.dart';
import 'package:paystation/app/repositories/buysell_repository.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';

class DueDashboardController extends GetxController {
  // Totals
  var totalDue = 0.0.obs;
  var todayDue = 0.0.obs;
  var pendingDue = "".obs;
  var selectedMonth = "".obs;
  var allCheck = false.obs;
  var collectedDue = "".obs;
  var selectedStartDate = "".obs;
  var selectedEndDate = "".obs;
  var paymentUrl = "".obs;
  var companyList = <Company>[].obs;
  var customerDueList = <DatumCustomerDue>[].obs;
  var customerDueListPaid = <DatumCustomerDue>[].obs;
  var duePaymentHistoryList = <DatumDuePayment>[].obs;
  var customerList = <DatumCustomer>[].obs;
  RxList<MonthlyDueData> monthlyDueChartData = <MonthlyDueData>[].obs;
  var customerListReport = <DatumCustomerReport>[].obs;
  var dueListByDate = <DatumDue>[].obs;
  var grandTotalByDate = GrandTotalsBydate().obs;
  var dueDetailsData = DatumDue().obs;
  var dueList = <Due>[].obs;
  var dueListID = <AddDueId>[].obs;
  var selectedDueListIDModel = <DatumCustomerDue>[].obs;
  var selectedDueListIDModelByDate = <DatumDue>[].obs;
  // Customer data
  var customers = <String>[
    "John Doe",
    "Jane Smith",
    "Alice Johnson",
  ].obs;

  var selectedCustomer = DatumCustomer().obs;

  // Input controllers
  var amountController = TextEditingController().obs;
  var detailsController = TextEditingController().obs;

  var nameController = TextEditingController().obs;
  var mobileController = TextEditingController().obs;
  var emailController = TextEditingController().obs;
  @override
  void onInit() {
    super.onInit();
    getDueCustomerList();
    dueSummary();
    duePaymentHistoryOfMerchant();
    fetchMonthlyDueSummary();
    // Dummy data for testing
    companyList.value = [
      Company(
        name: "Navana Distributors",
        count: 4,
        description: "Main wholesale distributor",
        totalDue: 15000,
        totalPaid: 50000,
        nextPayment: "2025-05-20",
      ),
      Company(
        count: 2,
        name: "Orion Traders",
        description: "Regional supplier",
        totalDue: 12000,
        totalPaid: 40000,
        nextPayment: "2025-05-25",
      ),
    ];

    dueList.value = [
      Due(
        amount: 5000.0,
        dueDate: "2025-05-25",
        dueGenerated: "2025-05-10",
        sendBy: "ABC Distributors",
        items: [
          DueItem(itemName: "Product A", quantity: 2, price: 1000),
          DueItem(itemName: "Product B", quantity: 3, price: 1000),
        ],
      ),

      Due(
        amount: 5000.0,
        dueDate: "2025-05-25",
        dueGenerated: "2025-05-10",
        sendBy: "ABC Distributors",
        items: [
          DueItem(itemName: "Product A", quantity: 2, price: 1000),
          DueItem(itemName: "Product B", quantity: 3, price: 1000),
        ],
      ),
      // More dues...
    ];
  }
  @override
  void onClose() {
    dueListID.clear();
    dueListByDate.clear(); // Clear the list when the page is popped
    print('CreateNewDueController closed and tempDueItems cleared');
    super.onClose();
  }
  getPaymentCollectionUrl() async {
    PaymentCollectionRepository()
        .getPaymentCollectionUrl('500', 'karim', '01726315133',
            'this@gmail.com', 'this is descroption', '1')
        .then((resp) {
      Get.back();
      if (resp['status'] == 'success') {
        paymentUrl.value = resp['payment_url'];

        refresh();

        if (Uri.parse(paymentUrl.value).isAbsolute) {
          Get.toNamed(Routes.WEBVIEW, arguments: {
            'paymentURL': paymentUrl.value,
            'title': 'Payment Collection'
          });
        }
      }
    });
  }
clearData(){
  dueListID.clear();
  dueListByDate.clear(); // Clear the list when the page is popped
  selectedDueListIDModelByDate.clear(); // Clear the list when the page is popped
  selectedDueListIDModel.clear(); // Clear the list when the page is popped
}
  void addDue() {
    if (selectedCustomer.value != null &&
        amountController.value.text.isNotEmpty) {
      Map<String, String> data = {
        'customer_id': selectedCustomer.value.id.toString(),
        'amount': amountController.value.text,
        'merchant_id': Get.find<AuthService>().currentUser.value.customerCode!,
        'details': detailsController.value.text,
        'status': 'pending',
        'due_last_date': DateTime.now().toString(),
      };
      BuySellRepository().addDueAmountForCustomer(data).then((e) {
        print("add due res is $e");
        if (e['success'] == true) {
          dueSummary();

          Get.showSnackbar(
              Ui.SuccessSnackBar(message: e['message'], title: 'Success'));
        } else {}
      });

      amountController.value.clear();
      detailsController.value.clear();
    } else {
      Get.snackbar("Error", "Please select a customer and enter amount.");
    }
  }
  void fetchMonthlyDueSummary() {
    // This is dummy data. Replace with your actual logic to aggregate
    // dueListByDate.value into month-wise created and collected amounts.
    monthlyDueChartData.value = [
      MonthlyDueData(month: 'Jan', createdAmount: 0.0, collectedAmount: 0.0),
      MonthlyDueData(month: 'Feb', createdAmount: 0.0, collectedAmount: 0.0),
      MonthlyDueData(month: 'Mar', createdAmount: 0.0, collectedAmount: 0.0),
      MonthlyDueData(month: 'Apr', createdAmount: 2000.0, collectedAmount: 1700.0),
      MonthlyDueData(month: 'May', createdAmount: 1600.0, collectedAmount: 1400.0),
      MonthlyDueData(month: 'Jun', createdAmount: 2200.0, collectedAmount: 1900.0),
      // Add more months
    ];
  }
  void addNewCustomerDue(String name, String mobile, String email) {
    if (name.isNotEmpty && !customers.contains(name)) {
      Map<String, String> data = {
        'name': name,
        'mobile': mobile,
        'email': email,
        'merchant_id': Get.find<AuthService>().currentUser.value.customerCode!,
      };
      BuySellRepository().addCustomerForDue(data).then((e) {
        print("res is $e");
        if (e['success'] == true) {
          getDueCustomerList();
          Get.back();
        } else {}
      });
    } else {
      Get.snackbar("Error", "Name is required and must be unique.");
    }
  }

  void getDueCustomerList() {
    Map<String, String> data = {
      'merchant_id': Get.find<AuthService>().currentUser.value.customerCode!,
    };
    BuySellRepository().getCustomerForDue(data).then((e) {
      DueCustomerListModel model = DueCustomerListModel.fromJson(e);
      customerList.value = model.data!;
      selectedCustomer.value = customerList.value.last;
      print("response is $e");
    });
  }

  void dueSummary() {
    Map<String, String> data = {
      'merchant_id': Get.find<AuthService>().currentUser.value.customerCode!,
    };
    print("due report +++++++++++++++++++=");
    BuySellRepository().dueSummary(data).then((e) {
      print("due report response is $e");
      if (e['success'] == true) {
        DueReportModel model = DueReportModel.fromJson(e);
        customerListReport.value = model.data!;
        pendingDue.value = model.grandTotals!.totalPending!.toString();
        collectedDue.value = model.grandTotals!.totalCompleted!.toString();
      } else {}
    });
  }

  void duePaymentHistoryOfMerchant() {
    print("i am here 888");
    BuySellRepository()
        .duePaymentHistory(
            '0', Get.find<AuthService>().currentUser.value.customerCode!)
        .then((e) {
      print("due payment response is $e");
      if (e['success'] == true) {
        DuePaymentHistoryModel model = DuePaymentHistoryModel.fromJson(e);
        duePaymentHistoryList.value = model.data!;
      } else {}
    });
  }

  void pickEndDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.parse(selectedEndDate.value),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      selectedEndDate.value = picked.toString();
      getDueByDate(0);
    }
  }

  void pickStartDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.parse(selectedEndDate.value),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      selectedStartDate.value = picked.toString();
      getDueByDate(0);
    }
  }

  void getDueByDate(type) {
    Map<String, String> data = {
      'start_date': selectedStartDate.value,
      'end_date': selectedEndDate.value,
      'merchant_id': Get.find<AuthService>().currentUser.value.customerCode!,
    };
    print("getDueByDate+++++++++++++++++++=");
    BuySellRepository().getDueByDate(data).then((e) {
      print("getDueByDate response is $e");
      if (e['success'] == true) {
        DueListByDateModel model = DueListByDateModel.fromJson(e);
        dueListByDate.value = model.data!;
        grandTotalByDate.value = model.grandTotals!;

        if (type == 1) {
          Get.toNamed(Routes.ONEMONTHDUE);
        }
      } else {}
    });
  }

  Future<void> share() async {
    final user = Get.find<AuthService>().currentUser.value;
    final title = 'Due Collection Link from ${user.outletName ?? 'Merchant'}';

    final rawUrl = paymentUrl.value.trim();
    if (rawUrl.isEmpty) {
      Get.snackbar('Error', 'No payment URL available',
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    final uri = Uri.tryParse(rawUrl);
    if (uri == null) {
      Get.snackbar('Error', 'Invalid payment URL',
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    await SharePlus.instance.share(
      ShareParams(
        title: title,            // may not be used by all targets
        subject: title,          // used by e.g. email
        text: '$title\n$uri',    // <-- include the link here; DO NOT set `uri:`
      ),
    );
  }
  void makeDuePaymentShare() {
    Map<String, String> data = {
      'due_id_list[]': dueListID.value[0].dueId.toString(),
      'is_sms_need': '0',
    };
    print("makeDuePaymentShare+++++++++++++++++++=");
    BuySellRepository().makeDuePaymentShare(data).then((e) {
      print("makeDuePaymentShare response is $e");
      if (e['success'] == true) {
        paymentUrl.value = e['payment_links'][0];

        print("makeDuePaymentShare response is ${paymentUrl.value}");
        share();
      } else {}
    });
  }
 void updateDue() {
    Map<String, String> data = {

      'customer_id': dueListID.value[0].dueId.toString(),
      'merchant_id': '0',

      'status': 'completed',
    };
    print("makeDuePaymentShare+++++++++++++++++++=");
    BuySellRepository().updateDue(dueDetailsData.value.id.toString(),data).then((e) {
      print("makeDuePaymentShare response is $e");
      if (e['success'] == true) {
        Get.showSnackbar(
            Ui.SuccessSnackBar(message: e['message'], title: 'Success'));

      } else {}
    });
  }

  double get totalDueAmount {
    if (customerDueList.isEmpty) {
      return 0.0;
    }
    // Sum the 'amount' from each CustomerDue object in the list
    return customerDueList.fold(
        0.0, (sum, item) => sum + double.parse(item.amount!));
  }

  // You can also add a formatted string getter if you prefer
  String get formattedTotalDueAmount {
    return '৳${totalDueAmount.toStringAsFixed(2)}'; // Format to 2 decimal places
  }

  void toggleDueSelection(dynamic data) {
    if (selectedDueListIDModel.contains(data)) {
      selectedDueListIDModel.remove(data);
    } else {
      selectedDueListIDModel.add(data);
    }

    // Rebuild dueListID from current selected list
    dueListID.value = selectedDueListIDModel
        .map((item) => AddDueId(dueId: item.id.toString()))
        .toList();

    print('Selected Due IDs Count: ${dueListID.length}');
  }

  void toggleDueSelectionByDate(dynamic data) {
    if (selectedDueListIDModelByDate.contains(data)) {
      selectedDueListIDModelByDate.remove(data);
    } else {
      selectedDueListIDModelByDate.add(data);
    }

    // Rebuild dueListID from current selected list
    dueListID.value = selectedDueListIDModelByDate
        .map((item) => AddDueId(dueId: item.id.toString()))
        .toList();

    print('Selected Due IDs Count: ${dueListID.length}');
  }

  void singleCustomerDue(String id) {
    BuySellRepository().singleCustomerDue(id).then((e) {
      if (e['success'] == true) {
        DueListOfCustomerModel model = DueListOfCustomerModel.fromJson(e);
        customerDueList.value = model.data!;
        customerDueListPaid.value =
            model.data!.where((e) => e.isPaid == 1).toList();

        Get.toNamed(Routes.SINGLECUSTOMERDUE);
      } else {}
      print("due report response is $e");
    });
  }
 void smsDueHistory(String id) {
    BuySellRepository().singleCustomerDue(id).then((e) {
      if (e['success'] == true) {
        DueListOfCustomerModel model = DueListOfCustomerModel.fromJson(e);
        customerDueList.value = model.data!;
        customerDueListPaid.value =
            model.data!.where((e) => e.isPaid == 1).toList();

        Get.toNamed(Routes.SINGLECUSTOMERDUE);
      } else {}
      print("due report response is $e");
    });
  }

  alertSMSConfirm(BuildContext context) {
    Get.dialog(AlertDialog(
        contentPadding: EdgeInsets.zero,
        content: SizedBox(
          height: Get.size.width - 100,
          width: Get.size.width,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "SMS Alert".tr,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                SizedBox(
                  height: 30,
                ),
                Text(
                  "Sending this SMS request will cost you".tr,
                ),
                Text(
                  "around".tr,
                ),
                SizedBox(
                  height: 30,
                ),
                Text(
                  "${(dueListID.value.length*.35).toStringAsFixed(2)} taka".tr,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                SizedBox(
                  height: 30,
                ),
               
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4.0,
                        vertical: 4,
                      ),
                      child: BlockButtonWidget(
                        width: Get.width * .3,
                        onPressed: () {
                          Get.back();
                        },
                        color: Colors.red,
                        text: Text(
                          'Cancel'.tr,
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4.0, vertical: 4),
                      child: BlockButtonWidget(
                        width: Get.width * .3,
                        onPressed: () {
                          sendDueSMS();
                        },
                        color: Get.theme.primaryColor,
                        text: Text(
                          'Continue'.tr,
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        )
        // actions: <Widget>[

        // ],
        ));
  }

  void sendDueSMS() {
    BuySellRepository().sendSMSDue(dueListID.value).then((e) {
      print("sendDueSMS response is: $e");
      if (e != null && e['success'] == true) {
        // Always null-check response
        Get.back(); // Navigate back on success
        dueListID.value.clear();
        Get.showSnackbar(
            Ui.SuccessSnackBar(message: e['message'], title: 'Success'));
      } else {
        String errorMessage = e != null && e['message'] != null
            ? e['message'].toString()
            : "Failed to send SMS payment link.";
        Get.snackbar("Error", errorMessage,
            snackPosition: SnackPosition.BOTTOM); // Show error
      }
    }).catchError((error) {
      print("Error in sendDueSMS: $error");
      Get.snackbar("Error", "An unexpected error occurred: $error",
          snackPosition: SnackPosition.BOTTOM);
    });
  }

  void showAddCustomerDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: Text("Learn Due Module"),
        content: LearnDue(),
      ),
    );
  }
}

class Company {
  final String name;
  final int count;
  final String description;
  final double totalDue;
  final double totalPaid;
  final String nextPayment; // Or DateTime if needed

  Company({
    required this.name,
    required this.count,
    required this.description,
    required this.totalDue,
    required this.totalPaid,
    required this.nextPayment,
  });
}

class Due {
  final double amount;
  final String dueDate;
  final String dueGenerated;
  final String sendBy;
  final List<DueItem> items;

  Due({
    required this.amount,
    required this.dueDate,
    required this.dueGenerated,
    required this.sendBy,
    required this.items,
  });
}

class DueItem {
  final String itemName;
  final int quantity;
  final double price;

  DueItem({
    required this.itemName,
    required this.quantity,
    required this.price,
  });
}

class AddDueId {
  final String dueId; // Or int dueId; depending on your backend's expectation

  AddDueId({required this.dueId});

  // If you need to convert to map later, though for query params, direct string building is better
  Map<String, dynamic> toJson() {
    return {
      'dueId': dueId,
    };
  }
}
class MonthlyDueData {
  final String month; // e.g., 'Jan', 'Feb'
  final double createdAmount;
  final double collectedAmount;

  MonthlyDueData({required this.month, required this.createdAmount, required this.collectedAmount});
}