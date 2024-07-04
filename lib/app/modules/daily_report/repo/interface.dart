import 'package:paystation/app/models/daily_report_model.dart';

abstract class DailyReportRepoInterface {
  Future<DailyReportModel> getDailyReports({String date = '0'});
  Future reportDetail(startDate, endDate);
}
