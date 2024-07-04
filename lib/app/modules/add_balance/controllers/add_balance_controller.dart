import 'package:get/get.dart';
import 'package:paystation/app/models/mfsPaymentType.dart';
import 'package:paystation/app/modules/add_balance/controllers/interface.dart';
import 'package:paystation/app/modules/add_balance/repo/interface.dart';
import 'package:paystation/app/modules/add_balance/repo/mfsPayment_type_repositoy.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class AddbalanceController extends GetxController implements AddbalanceControllerInterface {
  //TODO: Implement DailyReportController
  final MfsPaymentTypeRepositoryInterface _mfsPaymentTypeRepositoryInterface = mfsPaymentTypeRepository();
  final paymentUrl = ''.obs;
  final paymentURlLoaded = false.obs;

  final dailyReportLoaded = false.obs;

  final amount = ''.obs;
  final gateway = ''.obs;

  final paymentTypes = <MFSPaymentTypeModel>[].obs;

  @override
  Future<void> onInit() async {
    getPaymentType();

    // mfsName.value = Get.arguments['name'] ?? "";
    // mfsLogo.value = Get.arguments['images'] ?? "";
    // mfsCode.value = Get.arguments['code'] ?? "";

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  getPaymentType() async {
    _mfsPaymentTypeRepositoryInterface.getBusinessType().then((resp) {
      paymentTypes.value = resp;
      print(paymentTypes.value.length);
      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

  @override
  getAddPaymentUrl() async {
    Ui.customLoaderDialog();

    _mfsPaymentTypeRepositoryInterface.getPaymentCollectionUrl(amount.value, gateway.value).then((resp) {
      Get.back();
      if (resp['status'] == 'success') {
        paymentUrl.value = resp['payment_url'];
        paymentURlLoaded.value = true;
        print(paymentUrl.value);

        if (Uri.parse(paymentUrl.value).isAbsolute) {
          var data = {
            "paymentURL": paymentUrl.value,
            "title": "Add Balance",
          };
          Get.toNamed(Routes.WEBVIEW, arguments: data);
        }
      }
    });
  }
}
