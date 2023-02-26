import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/billDetails.dart';
import 'package:paystation/app/models/billpayhistorymodel.dart';
import 'package:paystation/app/services/auth_service.dart';

abstract class BillPayDetailsRepoInterface {


  Future<BillPayDetails> getBillDetails(String id);
}
