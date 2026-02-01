import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/hotline_model.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';

class HotLineRepo {
  Future getMerchantList() async {
    APIManager _manager = APIManager();
    final response = await _manager.getWithHeader(ApiClient.getRtnMerchantList, {'token': 'c5f42e5b-5a2b-46c6-a6f7-9af470b60f9b'});

    print('getRtnMerchantList: ${response}');

    return response;
  }

  Future getHotline() async {
    APIManager _manager = APIManager();
    final response = await _manager.get(ApiClient.hotline);

    print('operators number: ${response}');

    return HotLineModel.fromJson(response);
  }

  Future getRtnBankList() async {
    print('++++++++++++++ hlw bro ++++++++');
    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(
        ApiClient.rtnBankList, {}, headers);

    print('get rtn  bank  list ++++++++: ${response}');

    return response;
  }
  // curl --location 'https://merchant.paystation.com.bd/api/appapi/rtn-deposit-history/6054' \
  // --header 'token: c5f42e5b-5a2b-46c6-a6f7-9af470b60f9b'
  Future getRtnHistory() async {
    print('++++++++++++++ hlw bro ++++++++');
    String customerCode = Get.find<AuthService>().currentUser.value.customerCode!;


    APIManager _manager = APIManager();
    final response = await _manager.getWithHeader(
        '${ApiClient.rtnHistory}$customerCode', {'token' : 'c5f42e5b-5a2b-46c6-a6f7-9af470b60f9b'});

    print('get getRtnHistory ++++++++: ${response}');

    return response;
  }
}
