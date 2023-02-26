import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/payment_collection_history_model.dart';
import 'package:paystation/app/services/auth_service.dart';

abstract class PayCollectionHisRepoInterface {

  Future getReports({String searchValue = ''});
}
