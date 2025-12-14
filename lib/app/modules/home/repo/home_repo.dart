import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/ad_banner_model.dart';
import 'package:paystation/app/models/dashboardReportModel.dart';
import 'package:paystation/app/models/transaction_verify_payment.dart';
import 'package:paystation/app/modules/home/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';

import '../../../services/location_service.dart' ;

class HomeRepository extends HomeCheckRepositoryInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();

  @override
  Future balanceCheck() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.balanceCheck, {}, headers);

    print('user balanceCheck: ${response}');
    return response;
  }

  @override
  Future<DahsboardReportModel> dashboardData() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    print(headers);

    APIManager _manager = APIManager();
    final response =
    await _manager.getWithHeader(ApiClient.dashboardData, headers);

    print('dashboard data: ${response}');
    return DahsboardReportModel.fromJson(response);
  }
  Future<List<TransactionVerifyPaymentModel>> getTransactionPaymentMethods() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    var headers = {'token': token};
    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.transactionVerifyPaymentMethod, {'for_trx_verify': '1'}, headers);

    print('transaction verify: ${response}');
    return List.from(response.map((item) => TransactionVerifyPaymentModel.fromJson(item)));
  }

  Future transactionVerify(
    String paymentMethod,
    String txid,
  ) async {
    String token = Get.find<AuthService>().currentUser.value.token!;
    String referenceNo = Get.find<AuthService>().currentUser.value.mobileNumber!;
    print(token);

    var headers = {'token': token};
    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.transactionVerify, {'payment_method_code': paymentMethod, 'trxId': txid, 'referenceNo': referenceNo}, {});

    print('transaction verify: ${response}');
    return response;
  }

  @override
  Future<List<AdBannerModel>> getBanner() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.advertisementBanner, {'app_for': 'Merchant'}, headers);

    print('banner: ${response}');
    return List.from(response.map((item) => AdBannerModel.fromJson(item)));
  }
}
