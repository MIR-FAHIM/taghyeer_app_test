import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/registration_payment_info_model.dart';
import 'package:paystation/app/modules/signup_service_fee_confirm/repo/interface.dart';

class RegistartionPaymentRepository extends SignupPaymentRepositoryInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();

  @override
  Future<RegistrationPaymentInformationModel> RegPaymentInfo(String mobileNumber, String serviceFeeID) async {
    print('RegistartionPaymentRepository.RegPaymentInfo: $serviceFeeID');
    Map number = {'number': '$mobileNumber', 'service_fee_type_id': serviceFeeID};

    final response = await _apiManagerInterface.postAPICall(ApiClient.registartionPaymentinfo, number);

    print('user 2: ${response}');
    return RegistrationPaymentInformationModel.fromJson(response);
  }

  @override
  Future getPaymentCollectionUrl(
    String phone,
    String amount,
    String id,
  ) async {
    // String token = Get.find<AuthService>().currentUser.value.token!;

    Map paymentCollectionData = {'number': phone, 'payment_amount': amount, 'id': id};

    // var headers = {'token': token};

    final response = await _apiManagerInterface.postAPICall(ApiClient.regPaymentUrl, paymentCollectionData);

    print('payment collection url: ${response}');
    return response;
  }
}
