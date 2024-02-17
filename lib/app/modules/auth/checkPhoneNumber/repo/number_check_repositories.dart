import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/modules/auth/checkPhoneNumber/repo/interface.dart';


class NumberCheckRepository extends NumberCheckRepositoryInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();

  @override
  Future checkNumberDuplicacy(String mobileNumber) async {
    Map number = {'number': '$mobileNumber'};

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.numberDuplicacyCheck, number, {'remark': 'Merchant'});

    print('user number: ${response['message']}');
    return response;
  }
}
