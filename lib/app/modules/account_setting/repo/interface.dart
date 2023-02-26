import 'package:paystation/app/models/service_fee_model.dart';

abstract class AccountSettingRepositoryInterface {
  Future saveAccountInfo(
      String name,
      String nid,
      String email,
      String mobile,
      String divisionId,
      String districtID,
      String thanaId,
      String unionId,
      String wordNo,
      String permAddress,
      String presentAddress,
      );

  Future accountInfo();

  Future<ServiceFeeModel> getServiceFee();
}