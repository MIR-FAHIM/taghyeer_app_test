import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/mfsPaymentType.dart';
import 'package:paystation/app/modules/add_balance/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';

class mfsPaymentTypeRepository extends MfsPaymentTypeRepositoryInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();
  @override
  Future<List<MFSPaymentTypeModel>> getBusinessType() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {'token': token};

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.mfsPaymentType, {}, headers);

    print('payment type: ${response}');

    return List.from(response.map((item) => MFSPaymentTypeModel.fromJson(item)));
  }

  @override
  Future getPaymentCollectionUrl(
    String amount,
    String gateway,
  ) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    // print(amount);

    Map paymentCollectionData = {
      'amount': amount,
      'cust_name': Get.find<AuthService>().currentUser.value.customerName ?? '',
      'cust_phone': Get.find<AuthService>().currentUser.value.mobileNumber ?? '',
      'cust_email': '',
      'description': 'Add Balance',
      'gateway': gateway,
    };

    var headers = {'token': token};

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.balanceAddpaymentURL, paymentCollectionData, headers);

    print('payment collection url: ${response}');
    return response;
  }
}
