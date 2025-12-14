import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/modules/auth/change_password/repo/interface.dart';

import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';

class PassRepository extends PassRepositoryInterface {
  final userdata = GetStorage();
  final APIManagerInterface _apiManagerInterface = APIManager();

  Future pinChange(String oldPin, String newPin) async {
    String token = Get.find<AuthService>().currentUser.value.token!;
    Map pinData = {
      'old_pin': oldPin,
      'new_pin': newPin,
    };

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.pinChange, pinData, headers);

    print('user pin: ${response}');
    return response;
  }
}
