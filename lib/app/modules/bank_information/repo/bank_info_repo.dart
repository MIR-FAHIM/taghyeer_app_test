import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/bank_model.dart';
import 'package:paystation/app/models/user_bank_information_model.dart';
import 'package:paystation/app/modules/bank_information/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';

class BankInfoRepository extends BankInfoRepositoryInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();
  @override
  Future<List<BankModel>> getBankList() async {
    final response = await _apiManagerInterface.get(ApiClient.bankList + '1');

    print('bank list: ${response}');
    return List.from(response.map((item) => BankModel.fromJson(item)));
  }

  Future getMyBenificiary() async {
    var headers = {
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.getWithHeader(
        ApiClient.getMyBenificiary, headers);

    print('my benificiary list: ${response}');
    return response;
  }

  Future getBenificiaryInfo(mobile) async {
    var headers = {
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.getWithHeader(
        ApiClient.getBenificiaryInfo + mobile, headers);

    print('my benificiary info: ${response}');
    return response;
  }

  Future addBenificiaryInfo(acc_id) async {
    var headers = {
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.addBenificiary, {'added_acc': acc_id}, headers);

    print('add benificiary info: ${response}');
    return response;
  }

  Future balanceTransferBenificiary(Map data) async {
    var headers = {
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.balanceTransferBenificiary, data, headers);

    print('balance transfer info: ${response}');
    return response;
  }

  @override
  Future saveBankInfo(String bankId, String accountName, String accounNo,
      String routingNo) async {

    var headers = {
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    Map bankData = {
      'bank_id': bankId,
      'acc_name': accountName ?? '',
      'acc_no': accounNo,
      'routing_no': routingNo ?? '',
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.bankInfoSave, bankData, headers);

    print('bank save: ${response}');
    return response;
  }

  @override
  Future editBankInfo(String bankId, String accountName, String accounNo,
      String routingNo) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);
    // --form 'account_id="29"' \
    // --form 'acc_name=""' \
    // --form 'acc_no="01743911996"' \
    // --form 'routing_no=""
    Map bankData = {
      'account_id': bankId,
      'acc_name': accountName ?? '',
      'acc_no': accounNo,
      'routing_no': routingNo ?? '',
    };
    var headers = {
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.updateBankInfo, bankData, headers);

    print('bank save: ${response}');
    return response;
  }

  @override
  Future deleteBankInfo(String accId) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);
    // --form 'account_id="29"' \
    // --form 'acc_name=""' \
    // --form 'acc_no="01743911996"' \
    // --form 'routing_no=""
    Map bankData = {
      'account_id': accId,
    };

    var headers = {
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.deleteBankInfo, bankData, headers);

    print('bank save: ${response}');
    return response;
  }

  @override
  Future<List<UserBankInformationModel>> getBankInfo() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map bankData = {
      'bank_id': 'all',
    };

    var headers = {
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.getBankInformation, bankData, headers);

    print('bank info: ${response}');
    return List.from(
        response.map((item) => UserBankInformationModel.fromJson(item)));
  }
}
