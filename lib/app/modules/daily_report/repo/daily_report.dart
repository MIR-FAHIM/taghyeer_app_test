import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/daily_report_model.dart';
import 'package:paystation/app/modules/daily_report/repo/interface.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';

class DailyReportRepo extends DailyReportRepoInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();

  @override
  Future<DailyReportModel> getDailyReports({String date = '0'}) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map data = {'date': date};

    var headers = {'token': token};
    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.dailyReport, data, headers);

    print('daily report data: ${response}');

    return DailyReportModel.fromJson(response);
  }



  @override
  Future reportDetail(startDate, endDate) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    print(token);

    Map data =
    {
      'startDate': startDate,
      'endDate': endDate,

    };

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.detailsPgwReportUrl, data, headers);

    print('detail table report data ++++++++++++++++: ${response}');

    return response;
  }


}
