import 'package:paystation/app/models/ad_banner_model.dart';
import 'package:paystation/app/models/dashboardReportModel.dart';

abstract class HomeCheckRepositoryInterface {
  Future balanceCheck();

  Future<DahsboardReportModel> dashboardData();

  Future<List<AdBannerModel>> getBanner();
}
