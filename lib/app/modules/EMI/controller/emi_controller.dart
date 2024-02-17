import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/emi/bank_tenure_model.dart';
import 'package:paystation/app/models/emi/emi_bank_list_model.dart';
import 'package:paystation/app/models/emi/emi_pay_model.dart';
import 'package:paystation/app/models/mfsPaymentType.dart';
import 'package:paystation/app/modules/add_balance/controllers/interface.dart';
import 'package:paystation/app/modules/add_balance/repo/interface.dart';
import 'package:paystation/app/modules/add_balance/repo/mfsPayment_type_repositoy.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../models/emi/emi_calculate_model.dart';
import '../../../repositories/operators_repository.dart';

class EMIController extends GetxController {
  //TODO: Implement DailyReportController
  final OperatorRepository _mfsPaymentTypeRepositoryInterface = OperatorRepository();
  final selectedBank = ''.obs;
  final grpValue = 0.obs;
  final selectedTenure = ''.obs;
  final rate = 0.0.obs;
  final paymentURlLoaded = false.obs;
  final amountController = TextEditingController().obs;
  final dailyReportLoaded = false.obs;
  final bankID = "".obs;
  final tenureID = "".obs;
  final amount = ''.obs;
  final gateway = ''.obs;
  final list = <String>["one", "two"].obs;
  final value = 20.0.obs;
  final isChecked = false.obs;
  final emiBankList = <DatumEmiBank>[].obs;
  final emiDetails = EmiBankCalculateModel().obs;
  final emiPaymentModel = EmiBankPaymentModel().obs;
  final emiBankTenureList = <DatumTenure>[].obs;
  //details
  final paymentUrl = "".obs;
  final principle_amount ="".obs;
final  rateModel ="".obs;
final interest ="".obs;
final principle_amount_monthly ="".obs;
final  interest_monthly ="".obs;
  final intMonthly ="".obs;
 final total_amount ="".obs;
 final   paiChartSelectionDatas = <PieChartSectionData>[].obs;
  @override
  Future<void> onInit() async {
    getEmiBankListController();
    getEmiBankTenureListController(1);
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
  launchURL() async {


    const String googleMapslocationUrl = "https://www.paystation.com.bd/terms-conditions.php";



    final String encodedURl = Uri.encodeFull(googleMapslocationUrl);

    if (await canLaunch(encodedURl)) {
      await launch(encodedURl);
    } else {
      print('Could not launch $encodedURl');
      throw 'Could not launch $encodedURl';
    }
  }
  getEmiBankListController() async {
    _mfsPaymentTypeRepositoryInterface.getEmiBankList().then((resp) {
      emiBankList.value = resp;

      print(emiBankList.value.length);
      // userData.value.businessType = businessTypes[0].id!.toString();
      selectedBank.value = emiBankList[0].name;
     bankID.value = emiBankList[0].id!.toString();
      dailyReportLoaded.value = true;
    });
  }
  getEmiBankTenureListController(id) async {
    _mfsPaymentTypeRepositoryInterface.getBankTenureList(id).then((resp) {
      emiBankTenureList.value = resp;
      print(emiBankTenureList.value.length);
      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }
  getEmiBankRateController() async {
    _mfsPaymentTypeRepositoryInterface.getBankRate(bankId: bankID.value, tenureId: tenureID.value, amount: amountController.value.text).then((resp) {
      rate.value = double.parse(resp['data']["rate"]);
      print(rate.value);
      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

  calculateEmiController() async {
    _mfsPaymentTypeRepositoryInterface.calculateEmi(bankId: bankID.value, tenureId: tenureID.value, amount: amountController.value.text).then((resp) {
      emiDetails.value = resp;
      if(emiDetails.value.data != null){
        Get.toNamed(Routes.EMIDETAILS, arguments: [emiDetails.value]);
        paiChartSelectionDatas.value = [


          PieChartSectionData(
            color: Color(0xFF2695E2),
            value: double.parse(emiDetails.value.data!.totalAmount!),


            showTitle: false,
            radius: 18,
          ),
          PieChartSectionData(
            color:AppColors.primaryColor,
            value:double.parse(emiDetails.value.data!.totalAmount!)-double.parse(emiDetails.value.data!.principleAmount!),
            showTitle: false,
            radius: 16,
          ),
        ];
      } else {

      }
      //Get.toNamed(Routes.EMIDETAILS);
      print(emiDetails.value);
      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

  emiPayLinkController() async {
    _mfsPaymentTypeRepositoryInterface.emiPayLink(
        bankId: bankID.value, tenureId: tenureID.value, principle_amount: principle_amount.value,
        rate: rateModel.value, interest: interest.value, total_amount: total_amount.value,
        intMonthly: interest_monthly.value, interest_monthly: interest_monthly.value,
        principle_amount_monthly: principle_amount_monthly.value).then((resp) {


      emiPaymentModel.value = resp;


      if (emiPaymentModel.value.data!.status == 'success') {
        paymentUrl.value = emiPaymentModel.value.data!.paymentUrl;
        paymentURlLoaded.value = true;
        print(paymentUrl.value);

        if (Uri.parse(paymentUrl.value).isAbsolute) {
          var data = {
            "paymentURL": paymentUrl.value,
            "title": "Add EMI",
          };
          Get.toNamed(Routes.WEBVIEW, arguments: data);
        }
      }
      //Get.toNamed(Routes.EMIDETAILS);
      print(emiPaymentModel.value);
      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

}
