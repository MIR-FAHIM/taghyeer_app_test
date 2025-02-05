
import 'package:paystation/app/models/billDetails.dart';

abstract class BillPayDetailsRepoInterface {


  Future<BillPayDetails> getBillDetails(String id);
}
