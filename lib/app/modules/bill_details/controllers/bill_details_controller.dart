import 'package:get/get.dart';
import 'package:paystation/app/models/billDetails.dart';
import 'package:paystation/app/modules/bill_details/controllers/interface.dart';
import 'package:paystation/app/modules/bill_details/repo/bill_details_repo.dart';
import 'package:paystation/app/modules/bill_details/repo/interface.dart';

class BillDetailsController extends GetxController implements BillDetailsControllerInterface {
  //TODO: Implement BillDetailsController
  final BillPayDetailsRepoInterface _billPayDetailsRepoInterface = BillPayDetailsRepo();
  final billId = ''.obs;
  final billDetails = BillPayDetails().obs;
  final billDetailsLoaded = false.obs;
  @override
  void onInit() {
    billId.value = Get.arguments;
    getBillDetails();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  getBillDetails() async {
    _billPayDetailsRepoInterface.getBillDetails(billId.value).then((resp) {
      billDetails.value = resp;
      billDetailsLoaded.value = true;
    });
  }
}
