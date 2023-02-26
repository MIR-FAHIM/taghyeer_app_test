import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/notification_model.dart';
import 'package:paystation/app/models/transaction_inbox_model.dart';
import 'package:paystation/app/models/transaction_report_model.dart';
import 'package:paystation/app/models/transaction_type_model.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:http/http.dart' as http;

class NotificationRepository {
  Future<NotificationModel> getNotifications() async {
    String acc_no = Get.find<AuthService>().currentUser.value.customerCode!;
    Map notificationData = {
      'acc_no': acc_no,
      'type': 'Retailer',
    };

    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.notifications, notificationData, {});

    print('notifications: ${response}');
    return NotificationModel.fromJson(response);
  }

  Future<List<TransactionTypeModel>> gettransactionType() async {
    String token = Get.find<AuthService>().currentUser.value.token!;
    var headers = {'token': token};
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.transactionType, {}, headers);

    print('transaction type: ${response}');
    return List.from(response.map((item) => TransactionTypeModel.fromJson(item)));
  }

  // Future<List<TransactionReportModel>> gettransactionReport(
  //     {String type = '0', String from = '', String to = ''}) async {
  //   String token = Get.find<AuthService>().currentUser.value.token!;

  //   Map data = {'type': type, 'from': from, 'to': to};

  //   var headers = {'token': token};
  //   APIManager _manager = APIManager();
  //   final response = await _manager.postAPICallWithHeader(
  //       ApiClient.transactionReport, data, headers);

  //   print('transaction report: ${response}');
  //   return List.from(
  //       response.map((item) => Datum.fromJson(item)));
  // }

  Future<dynamic> gettransactionReport({String type = '0', String from = '', String to = ''}) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    // Map data = {'type': type, 'from': from, 'to': to};
    Map data = {'searchvalue': ''};

    var headers = {'token': token};
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.transactionReport, data, headers);

    print('transaction report: ${response}');
    return TransactionReportModel.fromJson(response);
  }

  Future getTransactionReportForInbox({String type = '0', String from = '', String to = ''}) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map data = {'type': type, 'from': from, 'to': to};
    // Map data = {'searchvalue': ''};

    var headers = {'token': token};
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.transactionReport, data, headers);

    print('transaction report: ${response}');
    return response;
  }
}
