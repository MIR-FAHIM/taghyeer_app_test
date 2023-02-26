import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/billpayhistorymodel.dart';
import 'package:paystation/app/modules/billpay_report/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';

class BillPayReportRepo extends BillPayReportRepoInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();

  @override
  Future<BillPayHistory> getBillHistory() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map body = {'bill_type_id': '0', 'from': '0', 'to': '0', 'search_key': '0'};

    var headers = {'token': token};

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.billHistory, body, headers);

    print('daily report data: ${response}');

    return BillPayHistory.fromJson(response);
  }
}
