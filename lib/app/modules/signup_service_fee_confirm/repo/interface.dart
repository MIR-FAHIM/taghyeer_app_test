import 'package:paystation/app/models/registration_payment_info_model.dart';

abstract class SignupPaymentRepositoryInterface {
  Future<RegistrationPaymentInformationModel> RegPaymentInfo(String mobileNumber, String serviceFeeID);

  Future getPaymentCollectionUrl(
    String phone,
    String amount,
    String id,
  );
}
