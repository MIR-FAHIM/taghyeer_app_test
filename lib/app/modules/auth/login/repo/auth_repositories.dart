import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/customer_model.dart';
import 'package:paystation/app/models/nid_data_model.dart';
import 'package:paystation/app/modules/auth/login/repo/interface.dart';

import 'package:paystation/app/services/auth_service.dart';

class AuthRepository extends AuthRepositoryInterface {
  final userdata = GetStorage();

  ///nid verification
  ///

  @override
  Future<NIDDataModel> nidVerification(String nid, String dob) async {
    NIDDataModel nidData = NIDDataModel();
    print('nid:$nid');
    print('dob;$dob');
    Map userData = {"national_id": nid, "team_tx_id": "", "person_dob": dob};

    var headers = {
      'x-api-key': 'cabc420e-5348-4566-9b43-8ef5921886bc',
      'Content-Type': 'application/json'
    };
    var request = http.Request('POST',
        Uri.parse('https://api.porichoybd.com/api/v2/verifications/autofill'));
    request.body =
        '''{\r\n  "nidNumber": "$nid",\r\n  "englishTranslation": true,\r\n  "dateOfBirth": "$dob"\r\n}''';
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      nidData = NIDDataModel.fromJson(
          jsonDecode(await response.stream.bytesToString()));
    } else {
      print(response.reasonPhrase);
    }

    return nidData;
  }

  ///User login api call
  @override
  userLogin(String phoneNumber, String pass, String imei) async {
    Map _loginData = {
      'mobile': phoneNumber,
      'password': '$pass',
      'type': '7',
      'remark': 'Merchant',
      'imei': imei
    };

    APIManager _manager = APIManager();
    final response =
        await _manager.postAPICall(ApiClient.loginWithImei, _loginData);

    print('user login: ${response}');

    return response;
  }

  Future<CustomerModel> userLoginr(
      String phoneNumber, String pass, String imei) async {
    Map _loginData = {
      'mobile': phoneNumber,
      'password': '$pass',
      'type': '7',
      'remark': 'Merchant',
      'imei': imei
    };

    APIManager _manager = APIManager();
    final response =
        await _manager.postAPICall(ApiClient.loginWithImei, _loginData);

    print('user login: ${response}');
    if (response['result'] == 'success') {
      Get.find<AuthService>().setUser(CustomerModel.fromJson(response));
    }
    return CustomerModel.fromJson(response);
  }

  ///pin chnage

  Future pinChange(String oldPin, String newPin) async {
    String token = Get.find<AuthService>().currentUser.value.token!;
    Map pinData = {
      'old_pin': oldPin,
      'new_pin': newPin,
    };

    var headers = {'token': token};

    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(
        ApiClient.pinChange, pinData, headers);

    print('user pin: ${response}');
    return response;
  }

  ///duplicate nid check
  @override
  Future duplicateNIDCheck(String nid) async {
    print(nid);
    Map nidData = {'nid': nid};

    APIManager _manager = APIManager();
    final response =
        await _manager.postAPICall(ApiClient.duplicateNIDCheck, nidData);

    print('user nid check: ${response}');
    return response;
  }

//Forget Password
  @override
  Future forgetPassword(String newPassword) async {
    var imei = userdata.read('imeiNumber');
    var mobileNumber = userdata.read('mobile_number');
    print(imei);
    print(mobileNumber);
    Map pinData = {
      'number': mobileNumber,
      'new_password': newPassword,
      'imei': imei,
    };

    // var headers = {'token': token};

    APIManager _manager = APIManager();
    final response =
        await _manager.postAPICall(ApiClient.forgetPassword, pinData);

    print('user pin: ${response}');
    return response;
  }

  @override
  Future sendDeviceToken(String customer_code, String deviceToken) async {
    APIManager _manager = APIManager();
    final response = await _manager
        .get(ApiClient.deviceToken + '$customer_code/$deviceToken');

    print('device token resp: ${response}');

    return response;
  }
}
