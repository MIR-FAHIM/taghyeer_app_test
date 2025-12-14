import 'package:get/get.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/modules/recharge/repo/recharge_repository.dart';
import 'package:paystation/app/modules/webview/controllers/webview_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';
import 'package:paystation/common/ui.dart';

class BillPaymentController extends GetxController {
  //TODO: Implement BillPaymentController
  final paymentUrl = ''.obs;
  final paymentURlLoaded = false.obs;
  final count = 0.obs;
  final pin = "".obs;
  final disable = false.obs;
  final payment_id = ''.obs;
  final subscription_id = ''.obs;
  final amount = 0.0.obs;
  final refer_id = ''.obs;
  final servic_fee = ''.obs;
  final online_charge = ''.obs;
  final billpayLoaded = false.obs;
  final isChecked = false.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
  void increment() => count.value++;

  billPaymentChargePreview(
      {required bill_payment_id, required bill_refer_id}) async {
    print("my preview data is $bill_payment_id and $bill_refer_id");
    Map data = {
      'bill_payment_id': bill_payment_id.toString(),
      'bill_refer_id': bill_refer_id.toString()
    };

    print("my charge parameter inbo are $data");

    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    var url = '${ApiClient.v3baseUrl}/billpay/charge/preview';

    // var body = json.encode(data);

    var response =
        await http.post(Uri.parse(url), headers: headers, body: data);
    var resp = json.decode(response.body);
    print("my charge payment structure are ${resp['data']}");
    var datas = resp['data'];

    servic_fee.value = datas['service_charge'];

    online_charge.value = datas['charge_for_online_balance_received'];
    print('Bill Charge : $resp');
    billpayLoaded.value = true;
  }

  akashPayment() async {
    print("aksh called");
    Map data = {
      'subscriber_id': "45000002",
      'amount': "44",
    };

    String token = Get.find<AuthService>().currentUser.value.token!;

    // var headers = {'token': token};
    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    var url =
        '${ApiClient.v3baseUrl}/agent-app/tv/bill/akash/confirm-subscription-payment';

    // var body = json.encode(data);

    var response =
        await http.post(Uri.parse(url), headers: headers, body: data);
    var resp = json.decode(response.body);

    billpayLoaded.value = true;
  }

  Future<Map<dynamic, dynamic>> billPaymentController({
    int? billPaymentID,
    String? billRefId,
    String? billAmount,
    String? serviceCharge,
    String? onlineCharge,
    String? totalAmount,
  }) async {
    // print(billNumber);
    Map data = {
      'bill_payment_id': billPaymentID.toString(),
      'bill_refer_id': billRefId,
      'bill_amount': billAmount,
      'service_charge': serviceCharge,
      'charge_for_online_balance_received': onlineCharge,
      'grand_total_amount': totalAmount,
      'pin': "123456",
    };


    var headers = {
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };
    var url = '${ApiClient.v3baseUrl}/billpay/pay/app-bill-payment-common';
    // var body = json.encode(data);
    var response =
        await http.post(Uri.parse(url), headers: headers, body: data);
    var resp = json.decode(response.body);
    print('Bill Detail : $resp');
    return resp;
  }

  getPaymentCollectionUrl(
      {int? billPaymentID,
      String? billRefId,
      String? billAmount,
      String? serviceCharge,
      String? onlineCharge,
      String? totalAmount,
      String? pin}) async
  {
    Map <String, dynamic> dataMap = {
      'billPaymentID': billPaymentID,
      'billRefId': billRefId,
      'billAmount': billAmount,
      'serviceCharge': serviceCharge,
      'onlineCharge': onlineCharge,
      'totalAmount': totalAmount,
      "remark": "Merchant"
    };

    Ui.customLoaderDialog();
    print("bill pay payment is calling $billPaymentID");

    print("My data map for bill is ${dataMap['billPaymentID']}");
    RechargeRepository()
        .getPaymentCollectionUrl(
      amount: billAmount,
      name: Get.find<AuthService>().currentUser.value.customerName!,
      phone: Get.find<AuthService>().currentUser.value.mobileNumber!,
      email: Get.find<AuthService>().currentUser.value.customerName!,
      desc: "BillPayment from user guest payment link",
      service: "BillPay",
      charge: "0",
      type: "BillPay",
    )
        .then((resp) {
      Get.back();
      if (resp['status'] == 'success') {
        paymentUrl.value = resp['payment_url'];
        paymentURlLoaded.value = true;
        refresh();

        if (Uri.parse(paymentUrl.value).isAbsolute) {
          Get.toNamed(Routes.BILLPAYWEB, arguments: {
            'paymentURL': paymentUrl.value,
            'title': 'Payment Collection',
            "data": dataMap
          });
        }
      } else if (resp["result"] == "failed") {
        Get.showSnackbar(
            Ui.ErrorSnackBar(message: resp["message"], title: 'Error'.tr));
      }
    });
  }
}
