import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/modules/payment_collection/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';

class PaymentCollectionRepository extends PaymentCollectionRepositoryInterface {
  @override
  Future getPaymentCollectionUrl(
    String amount,
    String name,
    String phone,
    String email,
    String desc,
    String charge,
  ) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map paymentCollectionData = {
      'amount': amount,
      'cust_name': name,
      'cust_phone': phone,
      'cust_email': email,
      'description': desc,
      'pay_with_charge': charge,
      "service": "Merchant Payment Collection",
      "payment_type": "payment_collection",
      "remark": "Merchant"
    };
    var headers = {'token': token};
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(
        "${ApiClient.paymentCollectionUrl}?remark=Merchant",
        paymentCollectionData,
        headers);
    print('payment collection url: ${response}');
    return response;
  }

  @override
  Future getReports({String searchValue = ''}) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map numberCheck = {"searchvalue": searchValue};
    print(token);

    var headers = {'token': token};

    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(
        "${ApiClient.paymentCollectionHistory}?remark=Merchant", numberCheck, {
      'token': token,
    });

    print('recharge report: ${response}');
    return response;
  }

  Future createBanglaQR() async {
    String token = Get.find<AuthService>().currentUser.value.token!;
    String customerCode = Get.find<AuthService>().currentUser.value.customerCode!;




    print('createBanglaQR res___customer code__________: ${customerCode}');


    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(
        "${ApiClient.createBanglaQR}$customerCode",{}, {'token': token} ,
    );

    print('createBanglaQR res_____________: ${response}');
    return response;
  }
}
