import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/withdraw_history_model.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';
import 'package:paystation/common/ui.dart';

class WithdrawRepository {
  Future withdrawMoney(String bankId, String amount, String pin) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map withdrawData = {'banking_id': bankId, 'amount': amount, 'pin': pin};

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.withdrawMoneyApi, withdrawData, headers);

    print('withdraw info: ${response}');
    return response;
  }
  Future moneyTransfer(String number, String amount, String gatewayID, String pin) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map body = {
      'number': number,
      'amount': amount,
      "gateway_id": gatewayID,
      "pin": pin,
      "remark": "Merchant"
    };

    var headers = {'token': token};
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.moneyWithdrawMfs, body, headers);

    print('money transfer: ${response}');

    return response;
  }
  Future<WithdrawHistoryModel> getWithdrawHis() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map withdrawData = {};

    var headers = {'token': token};
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.withdrawHistory, withdrawData, headers);

    print('withdraw info: ${response}');
    return WithdrawHistoryModel.fromJson(response);
  }
}
