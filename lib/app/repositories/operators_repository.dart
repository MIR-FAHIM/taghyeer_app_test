import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/emi/emi_calculator_tenure_model.dart';
import 'package:paystation/app/models/get_permission_model.dart';
import 'package:paystation/app/models/operator_model.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';
import '../models/emi/bank_tenure_model.dart';
import '../models/emi/emi_bank_list_model.dart';
import '../models/emi/emi_calculate_model.dart';
import '../models/emi/emi_pay_model.dart';

class OperatorRepository {
  Future<List<OperatorModel>> getOperators() async {
    APIManager _manager = APIManager();
    final response = await _manager.get(ApiClient.operators);
    print('operators number: ${response}');
    return List.from(response.map((item) => OperatorModel.fromJson(item)));
  }
  Future<GetPermissionModel> getDisablePermission() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    print(headers);

    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.getPermissionData, {},headers);

    print('permission data ****** ****** ******: ${response}');
    return GetPermissionModel.fromJson(response);
  }
  Future logOut() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    print(headers);

    APIManager _manager = APIManager();
    final response =
    await _manager.postAPICallWithHeader(ApiClient.v3logOut, {}, headers);

    print('log out: ${response}');
    return response;
  }
  Future<GetPermissionModel> getFeaturePermissionOnCustomer() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    print(headers);

    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.appFeaturePermissionOnCustomer, {},headers);

    print('permission data customer feature****** ****** ******: ${response}');
    return GetPermissionModel.fromJson(response);
  }

  Future refreshToken() async {
    String token = Get.find<AuthService>().currentUser.value.token!;
    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(
        ApiClient.refreshToken,
        {
          'refresh_token':
          Get.find<AuthService>().currentUser.value.refreshToken
        },
        headers);

    print('refreshToken data: ${response}');
    return response;
  }



  Future<List<DatumEmiBank>> getEmiBankList() async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICall(ApiClient.emiBankList, {});
    print('operators number: ${response}');
    return List.from(
        response["data"].map((item) => DatumEmiBank.fromJson(item)));
  }

  Future<List<DatumTenure>> getBankTenureList(bankId) async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICall(ApiClient.emiBankTenure, {
      "bank_id": bankId,
    });
    print('tenure data: ${response}');
    return List.from(
        response["data"].map((item) => DatumTenure.fromJson(item)));
  }
  //http://merchant.paystation.com.bd/api/appapi/getTenure&id=3
  //https://merchant.paystation.com.bd/api/appapi/getTenure?id=1
  Future<List<DatumTenureCal>> getBankTenureCalculatorList(
      id, merchantId) async {
    print("id $id and merchant id $merchantId");
    APIManager _manager = APIManager();
    final response =
        await _manager.getWithoutHeader("${ApiClient.emiBankCalculatorTenure}?acc_no=${Get.find<AuthService>().currentUser.value.customerCode}&id=$id",);
    print('tenure data for calculator: ${response}');
    return List.from(
        response["data"].map((item) => DatumTenureCal.fromJson(item)));
  }

  Future<EmiBankCalculateModel> calculateEmi({
    String? bankId,
    String? tenureId,
    String? amount,
  }) async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICall(ApiClient.calculateEmi, {
      "bank_id": bankId,
      "tenure_id": tenureId,
      "amount": amount,
    });
    print('tenure data: ${response}');
    return EmiBankCalculateModel.fromJson(response);
  }
  // curl --location 'https://merchant.paystation.com.bd/api/appapi/getGatewayChargeAmount' \
  // --header 'token: FixedTokenForPGWUsingAsCredentialsCanNotBeChanged' \
  // --form 'gateway_charge_bear="customer"' \
  // --form 'card_id="1"' \
  // --form 'merchant_id="104"' \
  // --form 'emi_charge="1000"' \
  // --form 'emi_rate="7.5"' \
  // --form 'amount="10000"' \
  // --form 'emi_charge_bear="customer"'
  Future emiCalculator(
      {String? bankId,
      String? tenureId,
      String? amount,
      String? emiCharge,
      String? emiRate,
        String? cardId,
      String? gateway_charge_bear,
      String? emi_charge_bear}) async {
    APIManager _manager = APIManager();
    print("calculator data are ${Get.find<AuthService>().currentUser.value.customerCode}+++++++++emi rate $emiRate, amount $amount");
    final response = await _manager.postAPICall(ApiClient.calculatorEMI, {
      "card_id": "1",
      "merchant_id": "104",
      "acc_no":Get.find<AuthService>().currentUser.value.customerCode,
      "amount": amount,
      "emi_charge": emiCharge,
      "emi_rate": emiRate,
      "gateway_charge_bear": gateway_charge_bear,
      "emi_charge_bear": emi_charge_bear,
      "emi_app": "1",

    });

    print('rmi calculator data: ${response}');

    return response;
  }

  Future<EmiBankPaymentModel> emiPayLink(
      {String? bankId,
      String? tenureId,
      String? principle_amount,
      String? rate,
      String? interest,
      String? total_amount,
      String? intMonthly,
      String? interest_monthly,
      String? principle_amount_monthly}) async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICall(ApiClient.emiPayLink, {
      "bank_id": bankId,
      "tenure_id": tenureId,
      "principle_amount": principle_amount,
      "rate": rate,
      "interest": interest,
      "principle_amount_monthly": principle_amount_monthly,
      "interest_monthly": interest_monthly,
      "emi_monthly": intMonthly,
      "total_amount": total_amount,

    });
    return response;

  }


    Future newEmiPayLink(
      {
        String? amount,
        String? totalCalculatedAmount,
        String? name,
        String?  mobile,
        String? remark,
        String?  email,
        String?  bank_name,
        String?  tenure,
        String?  emi_charge_on,
        String?  charge,
        String?   send_method,
        String?   rate,
        String?   merchant_id,}) async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithoutHeader(ApiClient.newEmiPayLink, {
   "amount": amount,
      "total_calculated_amount": totalCalculatedAmount,
    "name": name,
    "acc_no": Get.find<AuthService>().currentUser.value.customerCode,
    "mobile": mobile,
    "remark":  remark,
    "email": email,
    "bank_name": bank_name,
   "tenure": tenure,
    "emi_charge_on": emi_charge_on,
    "charge": charge,

    "rate": rate,
   "merchant_id": "104",
     "is_int_card":"1",

    });

    print('pay link emi data: ${response}');

    return response;
  }

  Future getBankRate({String? bankId, String? tenureId, String? amount}) async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICall(ApiClient.emiRate, {
      "bank_id": bankId,
      "tenure_id": tenureId,
    });

    print('rate data: ${response}');

    return response;
  }
}
