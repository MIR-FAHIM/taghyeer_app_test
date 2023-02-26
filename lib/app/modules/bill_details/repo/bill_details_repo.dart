import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/billDetails.dart';
import 'package:paystation/app/modules/bill_details/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';

class BillPayDetailsRepo extends BillPayDetailsRepoInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();
  @override
  Future<BillPayDetails> getBillDetails(String id) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    Map body = {'id': id};

    var headers = {'token': token};

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.billDetails, body, headers);

    print('daily report data: ${response}');

    return BillPayDetails.fromJson(response);
  }
}
