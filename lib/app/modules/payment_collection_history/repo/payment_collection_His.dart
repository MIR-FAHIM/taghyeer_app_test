import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/payment_collection_history_model.dart';
import 'package:paystation/app/modules/payment_collection/repo/interface.dart';
import 'package:paystation/app/modules/payment_collection_history/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';

class PaymentCollectionHisRepository extends PayCollectionHisRepoInterface{

  @override
  Future getReports({String searchValue = ''}) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map numberCheck = {"searchvalue": searchValue};
    print(token);

    var headers = {'token': token};

    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.paymentCollectionHistory, numberCheck, {
      'token': token,
    });

    print('recharge report: ${response}');
    return response;
  }
}
