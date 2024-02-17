import 'package:paystation/app/models/customer_model.dart';
import 'package:paystation/app/models/nid_data_model.dart';

abstract class AuthRepositoryInterface {
  Future<NIDDataModel> nidVerification(String nid, String dob);

  ///User login api call
  Future<CustomerModel> userLogin(String phoneNumber, String pass, String imei);

  ///duplicate nid check
  Future duplicateNIDCheck(String nid);

//Forget Password
  Future forgetPassword(String newPassword);

  Future sendDeviceToken(String customer_code, String deviceToken);
}
