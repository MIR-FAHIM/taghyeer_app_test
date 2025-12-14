import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/cashback_offer_model.dart';
import 'package:paystation/app/models/package_model.dart';
import 'package:paystation/app/models/recharge_report_model.dart';
import 'package:paystation/app/modules/recharge/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';

class RechargeRepository extends RechargeRepositoryInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();

  @override
  Future recharge(
    String number,
    String amount,
    String operatorID,
    String numberType,
    String pin,
    String ref,
  ) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map rechargeData = {
      'number': number,
      'amount': '$amount',
      'operator': '$operatorID',
      'number_type': numberType == 'Prepaid'
          ? 'pre-paid'
          : numberType == 'Postpaid'
              ? 'post-paid'
              : '',
      'pin': '$pin',
      'remark': 'Merchant',
      'reference': ref
    };
    print(rechargeData);
    print(token);

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.recharge, rechargeData, headers);

    print('recharge number: ${response}');
    return response;
  }

  @override
  Future<List<PackageModel>> getPackages(
      String operatorId, String packageId) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map packageData = {'operator_id': operatorId, 'package_type_id': packageId};
    print(packageData);
    print(token);

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.packages, packageData, headers);

    print('recharge number: ${response}');
    return List.from(response.map((item) => PackageModel.fromJson(item)));
  }

  Future getPaymentCollectionUrl(
      {String? amount,
      String? name,
      String? phone,
      String? email,
      String? desc,
      String? charge,
      String? service,
      String? type}) async {
    String token = Get.find<AuthService>().currentUser.value.token!;
    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    Map paymentCollectionData = {
      'amount': amount,
      'cust_name': name,
      'cust_phone': phone,
      'cust_email': email,
      'description': desc,
      'pay_with_charge': charge,
      "payment_type": "payment_collection",
      "service": service,
      "remark": "Merchant"
    };

    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(
        "${ApiClient.paymentCollectionUrl}?remark=Merchant",
        paymentCollectionData,
        headers);
    print('payment collection url: ${response}');
    return response;
  }

  @override
  Future<RechargeReportModel> getRechargeReports() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map numberCheck = {
      'token': '$token',
      'recharge_number': 'no_num',
    };

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface
        .postAPICallWithHeader(ApiClient.rechargeReport, numberCheck, headers);

    print('recharge his report: ${response}');
    return RechargeReportModel.fromJson(response);
  }

  @override
  Future<RechargeReportModel> getRechargeReportsSearch(String number) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map numberCheck = {
      'token': '$token',
      'recharge_number': number,
    };
    // print(packageData);
    print(token);

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface
        .postAPICallWithHeader(ApiClient.rechargeReport, numberCheck, {});

    print('recharge report: ${response}');
    return RechargeReportModel.fromJson(response);
  }

  @override
  Future<CashBackReportModel> getCashBackOffer(String operator) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    var id = operator.toString() == "" ? "0" : operator.toString();
    print('oparetor : $operator');

    Map operatorId = {
      'operator_id': id,
    };
    print(token);

    var headers = {'token': token};

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.cashbackOffer, operatorId, headers);

    print('CashBack Offer: ${response}');
    return CashBackReportModel.fromJson(response);
  }

  @override
  Future<List<PackageModel>> getAmountOffer(String operatorId) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    var headers = {'token': token};

    final response =
        await _apiManagerInterface.get(ApiClient.amountOffer + operatorId);

    print('recharge pffer: ${response}');
    return List.from(
        response['data'].map((item) => PackageModel.fromJson(item)));
  }

  @override
  Future getCommission(String amount, String operatorId) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map comCheck = {'operator_id': operatorId, 'amount': amount};
    // print(packageData);
    print(token);

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(
        ApiClient.commisionCheck, comCheck, headers);

    print('commission: ${response}');
    return response;
  }
}
