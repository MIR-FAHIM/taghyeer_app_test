import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/service_fee_model.dart';
import 'package:paystation/app/modules/account_setting/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';

class AccountSettingRepository extends AccountSettingRepositoryInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();
  @override
  Future saveAccountInfo(
    String name,
    String nid,
    String email,
    String mobile,
    String divisionId,
    String districtID,
    String thanaId,
    String unionId,
    String wordNo,
    String permAddress,
    String presentAddress,
  ) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map accountData = {
      'customer_name': name,
      'nid': nid,
      'email': email,
      'personal_mobile': mobile,
      'division_id': divisionId,
      'district_id': districtID,
      'thana_id': thanaId,
      'union_id': unionId,
      'word_no': wordNo,
      'premanent': permAddress,
      'present': presentAddress
    };

    var headers = {'token': token};

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.saveInfo, accountData, headers);

    print('account save: ${response}');
    return response;
  }

  @override
  Future accountInfo() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map accountData = {};

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.accountInfo, accountData, headers);

    print('account data: ${response}');
    return response;
  }

  Future uplaodImage({String? org_image}) async {
    print(
        "my image and customer acc is customer code is ______ ${Get.find<AuthService>().currentUser.value.customerCode}");
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map accountData = {
      "org_image": org_image!,
      "acc_no": Get.find<AuthService>().currentUser.value.customerCode,
    };

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface
        .postAPICallWithHeader(ApiClient.uploadOrgImage, accountData, {});

    print('account data image +++++++++++++: ${response}');
    return response;
  }

  Future uplaodTradeFrontImage({String? org_image}) async {
    print(
        "my image and customer acc is customer code is ______ ${Get.find<AuthService>().currentUser.value.customerCode}");
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map accountData = {
      "trade_front": org_image!,
      "acc_no": Get.find<AuthService>().currentUser.value.customerCode,
    };

    var headers = {'token': token};

    final response = await _apiManagerInterface
        .postAPICallWithHeader(ApiClient.uploadOrgImage, accountData, {});

    print('account data image +++++++++++++: ${response}');
    return response;
  }

  Future uplaodTradeBackImage({String? org_image}) async {
    print(
        "my image and customer acc is customer code is ______ ${Get.find<AuthService>().currentUser.value.customerCode}");
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map accountData = {
      "trade_back": org_image!,
      "acc_no": Get.find<AuthService>().currentUser.value.customerCode,
    };

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface
        .postAPICallWithHeader(ApiClient.uploadOrgImage, accountData, {});

    print('account data image +++++++++++++: ${response}');
    return response;
  }

  Future checkUserPorichoy(Map data) async {
    var headers = {
      'x-api-key': "a795943d-e4e9-4de8-b595-4947a856b7cc",
      'Content-Type': "application/json"
    };
    print("my data is $data");

    final response = await _apiManagerInterface.postAPICallWithEncoded(
        "https://api.porichoybd.com/api/v1/verifications/verify",
        data,
        headers);

    print('porichoy image +++++++++++++: ${response}');
    return response;
  }

  Future checkUserImagePorichoy(Map data) async {
    var headers = {
      'x-api-key': "a795943d-e4e9-4de8-b595-4947a856b7cc",
      'Content-Type': "application/json"
    };

    final response = await _apiManagerInterface.postAPICallWithEncoded(
        "https://api.porichoybd.com/api/v0/kyc/nid-person-values-image-match",
        data,
        headers);

    print('porichoy image +++++++++++++: ${response}');
    return response;
  }

  @override
  Future<ServiceFeeModel> getServiceFee() async {
    // String token = Get.find<AuthService>().currentUser.value.token!;

    // var headers = {'token': 'loqCAASkg4v9RnKAuQxZkZElJ5eTBYYZZyb19Awn'};

    Map data = {'remark': 'Agent'};

    final response =
        await _apiManagerInterface.postAPICall(ApiClient.serviceFee, data);

    print('Service Fee Types: ${response}');
    return ServiceFeeModel.fromJson(response);
    // return ServiceFeeModel.fromJson(response);
  }
}
