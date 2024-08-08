
import 'package:paystation/app/models/cashback_offer_model.dart';
import 'package:paystation/app/models/package_model.dart';
import 'package:paystation/app/models/recharge_report_model.dart';

abstract class RechargeRepositoryInterface {
  Future recharge(
    String number,
    String amount,
    String operatorID,
    String numberType,
    String pin,
      String ref,
  );
  Future<List<PackageModel>> getPackages(String operatorId, String packageId);

  Future<RechargeReportModel> getRechargeReports();

  Future<RechargeReportModel> getRechargeReportsSearch(String number);

  Future<CashBackReportModel> getCashBackOffer(String operator);

  Future<List<PackageModel>> getAmountOffer(String operatorId);

  Future getCommission(String amount, String operatorId);
}
