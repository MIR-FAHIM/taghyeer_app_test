import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/emi/bank_tenure_model.dart';
import 'package:paystation/app/models/emi/emi_bank_list_model.dart';
import 'package:paystation/app/models/emi/emi_calculator_model.dart';
import 'package:paystation/app/models/emi/emi_calculator_tenure_model.dart';
import 'package:paystation/app/models/emi/emi_pay_model.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../models/emi/emi_calculate_model.dart';
import '../../../repositories/operators_repository.dart';

class EMIController extends GetxController {
  //TODO: Implement DailyReportController
  final OperatorRepository _mfsPaymentTypeRepositoryInterface =
      OperatorRepository();
  final selectedBank = ''.obs;
  final selectedCard = 'mastercard'.obs;
  final grpPaymentbearByValueCus = 0.obs;
  final grpChargeBeer = 0.obs;
  final selectedCardId = 0.obs;
  final pgwCargeBeererCus = 0.obs;
  final grpValue = 0.obs;
  final pgwCargeBeererMer = 0.obs;
  final emiChargeBeererCus = 0.obs;
  final emiChargeBeererMer = 0.obs;
  final loadTenure = false.obs;
  final loadCreate = false.obs;
  final selectedTenure = ''.obs;
  var firstNumber = '0'.obs;
  var secondNumber = '0'.obs;
  var mathResult = '0'.obs;
  var operator = '+'.obs;
  final rate = 0.0.obs;
  final paymentURlLoaded = false.obs;
  final buttonClick = false.obs;
  final copyEmibuttonClick = false.obs;
  final payWithCharge = false.obs;
  final payWithOutCharge = false.obs;
  final amountController = TextEditingController().obs;
  final cusNameController = TextEditingController().obs;
  final cusMobileController = TextEditingController().obs;
  final cusEmailController = TextEditingController().obs;
  final dailyReportLoaded = false.obs;
  final bankID = "".obs;
  final cardID = "".obs;
  final tenureID = "".obs;
  final tenureRate = "".obs;
  final amount = ''.obs;
  final gateway = ''.obs;
  final list = <String>["one", "two"].obs;
  final value = 20.0.obs;
  final isChecked = false.obs;
  final emiBankList = <DatumEmiBank>[].obs;
  final cardList = [
    CardModel("mastercard", 1),
    CardModel("visa card", 2),
    CardModel("amex card", 3),
    CardModel("nexus pay", 4),
  ].obs;
  final emiDetails = EmiBankCalculateModel().obs;
  final emiBankModel = DatumEmiBank().obs;
  final emiCalculatorModel = EmiCalculatorModel().obs;
  final emiPaymentModel = EmiBankPaymentModel().obs;
  final emiBankTenureList = <DatumTenure>[].obs;
  final emiBankCalculatorTenureList = <DatumTenureCal>[].obs;
  //details
  final paymentUrl = "".obs;
  final principle_amount = "".obs;
  final rateModel = "".obs;
  final interest = "".obs;
  final principle_amount_monthly = "".obs;
  final interest_monthly = "".obs;
  final intMonthly = "".obs;
  final total_amount = "".obs;
  final paiChartSelectionDatas = <PieChartSectionData>[].obs;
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
    const String googleMapslocationUrl =
        "https://www.paystation.com.bd/terms-conditions.php";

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

      print("emi bank list are ${emiBankList.value.length}");
      // userData.value.businessType = businessTypes[0].id!.toString();

      bankID.value = emiBankList[0].id!.toString();
      selectedBank.value = emiBankList[0].name!;
      getEmiBankTenureCalculatorListController(bankID.value, '104');
      emiBankModel.value = emiBankList[0];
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

  getEmiBankTenureCalculatorListController(id, merchantId) async {
    loadTenure.value = true;
    _mfsPaymentTypeRepositoryInterface
        .getBankTenureCalculatorList(id, merchantId)
        .then((resp) {
      if (resp != null) {
        print("i am here 0111");
        tenureID.value = "";
        selectedTenure.value = "";
        emiBankCalculatorTenureList.value = resp;
        print(emiBankCalculatorTenureList.value.length);
        loadTenure.value = false;
      } else {
        print("i am here 02221");
        loadTenure.value = false;
      }
    });
  }

  getEmiBankRateController() async {
    _mfsPaymentTypeRepositoryInterface
        .getBankRate(
            bankId: bankID.value,
            tenureId: tenureID.value,
            amount: amountController.value.text)
        .then((resp) {
      rate.value = double.parse(resp['data']["rate"]);
      print(rate.value);
      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

  calculateEmiController() async {
    _mfsPaymentTypeRepositoryInterface
        .emiCalculator(
            emi_charge_bear:
                emiChargeBeererCus.value == 0 ? "merchant" : "customer",
            emiCharge: "1",
            emiRate: "1",
            cardId: selectedCardId.value.toString(),
            gateway_charge_bear:
                pgwCargeBeererCus.value == 0 ? "merchant" : "customer",
            bankId: bankID.value,
            tenureId: tenureID.value,
            amount: amountController.value.text)
        .then((resp) {
      emiDetails.value = resp;
      if (emiDetails.value.data != null) {
        Get.toNamed(Routes.EMIDETAILS, arguments: [emiDetails.value]);
        paiChartSelectionDatas.value = [
          PieChartSectionData(
            color: Color(0xFF2695E2),
            value: double.parse(emiDetails.value.data!.totalAmount!),
            showTitle: false,
            radius: 18,
          ),
          PieChartSectionData(
            color: AppColors.primaryColor,
            value: double.parse(emiDetails.value.data!.totalAmount!) -
                double.parse(emiDetails.value.data!.principleAmount!),
            showTitle: false,
            radius: 16,
          ),
        ];
      } else {}
      //Get.toNamed(Routes.EMIDETAILS);
      print(emiDetails.value);
      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

  creatEmiCalculatorController() async {
    print("tenure rate is ${tenureRate.value}");
    loadCreate.value = true;
    _mfsPaymentTypeRepositoryInterface
        .emiCalculator(
            emiCharge: tenureRate.value,
            emiRate: tenureRate.value,
            emi_charge_bear: grpChargeBeer.value == 0 ? "customer" : "merchant",
            gateway_charge_bear:
                grpPaymentbearByValueCus.value == 0 ? "customer" : "merchant",
            tenureId: tenureID.value,
            amount: amountController.value.text)
        .then((resp) {
      print("emi  response is $resp");
      emiCalculatorModel.value = EmiCalculatorModel.fromJson(resp);
      loadCreate.value = false;
      if (emiCalculatorModel.value.data != null) {
        Get.toNamed(Routes.EMIDETAILS, arguments: [emiCalculatorModel.value]);
        paiChartSelectionDatas.value = [
          PieChartSectionData(
            color: Color(0xFF2695E2),
            value: double.parse(
                emiCalculatorModel.value.data!.totalPayableAmount!),
            showTitle: false,
            radius: 18,
          ),
          PieChartSectionData(
            color: AppColors.primaryColor,
            value: double.parse(
                    emiCalculatorModel.value.data!.totalPayableAmount!) -
                double.parse(emiCalculatorModel.value.data!.amountOne!),
            showTitle: false,
            radius: 16,
          ),
        ];
      } else {
        loadCreate.value = false;
      }
      //Get.toNamed(Routes.EMIDETAILS);
      print(emiDetails.value);
      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

  showPopup(context, EmiCalculatorModel data) {
    return showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
            contentPadding: EdgeInsets.zero,
            //title: Text('Select '),
            content: Container(
              width: double.infinity,
              height: Get.height * .4,
              decoration: BoxDecoration(
                color: Get.theme.scaffoldBackgroundColor,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Container(
                      width: Get.width,
                      height: Get.height * .06,
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(.3),
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Amount',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black54),
                            ),
                            Text(
                              data.data!.amountOne!,
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Container(
                      width: Get.width,
                      height: Get.height * .06,
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(.3),
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Payable amount',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black54),
                            ),
                            Text(
                              double.parse(data.data!.totalPayableAmount)
                                  .toStringAsFixed(2),
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Container(
                      width: Get.width,
                      height: Get.height * .06,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLightColor,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'EMI charge rate',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black54),
                            ),
                            Text(
                              grpPaymentbearByValueCus.value == 1 &&
                                      grpChargeBeer.value == 1
                                  ? "0.0"
                                  : "${data.data!.emiRate.toString()}%",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Container(
                      width: Get.width,
                      height: Get.height * .06,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLightColor,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'EMI charge',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black54),
                            ),
                            Text(
                              grpPaymentbearByValueCus.value == 1 &&
                                      grpChargeBeer.value == 1
                                  ? "0.0"
                                  : double.parse(data.data!.totalEmiCharge)
                                      .floorToDouble()
                                      .toString(),
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Container(
                      width: Get.width,
                      height: Get.height * .06,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLightColor,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Payment Gateway Charge Amount',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black54),
                            ),
                            Text(
                              grpPaymentbearByValueCus.value == 1 &&
                                      grpChargeBeer.value == 1
                                  ? "0.0"
                                  : double.parse(data.data!.totalPgCharge)
                                      .floorToDouble()
                                      .toString(),
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                  ],
                ),
              ),
            )
            // actions: <Widget>[

            // ],
            );
      },
    );
  }

  emiCalculatorController(BuildContext context) async {
    _mfsPaymentTypeRepositoryInterface
        .emiCalculator(
            emiCharge: (double.parse(amountController.value.text) *
                    (double.parse(tenureRate.value)) /
                    100)
                .toString(),
            emiRate: tenureRate.value,
            emi_charge_bear:
                emiChargeBeererCus.value == 0 ? "customer" : "merchant",
            gateway_charge_bear:
                pgwCargeBeererCus.value == 0 ? "customer" : "merchant",
            tenureId: tenureID.value,
            amount: amountController.value.text)
        .then((resp) {
      emiCalculatorModel.value = EmiCalculatorModel.fromJson(resp);
      if (emiCalculatorModel.value.data != null) {
        showPopup(context, emiCalculatorModel.value);
      } else {}
      //Get.toNamed(Routes.EMIDETAILS);
      print(emiDetails.value);
      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

  emiPayLinkController() async {
    _mfsPaymentTypeRepositoryInterface
        .emiPayLink(
            bankId: bankID.value,
            tenureId: tenureID.value,
            principle_amount: principle_amount.value,
            rate: rateModel.value,
            interest: interest.value,
            total_amount: total_amount.value,
            intMonthly: interest_monthly.value,
            interest_monthly: interest_monthly.value,
            principle_amount_monthly: principle_amount_monthly.value)
        .then((resp) {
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

  createEmiPayLinkNew(
      {String? amount,
      String? totalCalculatedAmount,
      String? emiRate,
      String? gwCharge,
      String? emiC}) async {
    _mfsPaymentTypeRepositoryInterface
        .newEmiPayLink(
      totalCalculatedAmount: totalCalculatedAmount,
      amount: amount,
      name: cusNameController.value.text,
      mobile: cusMobileController.value.text,
      remark: "remark",
      email: cusEmailController.value.text,
      bank_name: bankID.value,
      tenure: tenureID.value,
      emi_charge_on: grpChargeBeer.value == 0 ? "0" : "1", //0 cus
      charge: grpPaymentbearByValueCus.value == 1 ? "0" : "1", //0 mer
      send_method: "0",
      rate: emiRate,
    )
        .then((resp) {
      if (resp["result"] == 'success') {
        paymentUrl.value = resp["payment_url"];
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

      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

  shareEmiLink(
      {String? amount,
      String? totalCalculatedAmount,
      String? emiRate,
      String? gwCharge,
      String? emiC}) async {
    buttonClick.value = true;
    _mfsPaymentTypeRepositoryInterface
        .newEmiPayLink(
      amount: amount,
      totalCalculatedAmount: totalCalculatedAmount,
      name: cusNameController.value.text,
      mobile: cusMobileController.value.text,
      remark: "Merchant",
      email: cusEmailController.value.text,
      bank_name: bankID.value,
      tenure: tenureID.value,
      emi_charge_on: grpChargeBeer.value == 0 ? "0" : "1", //0 cus
      charge: grpPaymentbearByValueCus.value == 1 ? "0" : "1", //0 mer
      send_method: "0",
      rate: emiRate,
    )
        .then((resp) {
      if (resp["result"] == 'success') {
        paymentUrl.value = resp["payment_url"];
        paymentURlLoaded.value = true;
        buttonClick.value = false;
        print(paymentUrl.value);
        copyToClipboard(paymentUrl.value);
        refresh();
        clearData();
        share();
        // if (Uri.parse(paymentUrl.value).isAbsolute) {
        //   var data = {
        //     "paymentURL": paymentUrl.value,
        //     "title": "Add EMI",
        //   };
        //   Get.toNamed(Routes.WEBVIEW, arguments: data);
        // }
      }
      //Get.toNamed(Routes.EMIDETAILS);

      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }

  clearData() {
    cusNameController.value.clear();
    cusMobileController.value.clear();
    cusEmailController.value.clear();
  }

  copyEmiLink(
      {String? amount,
      String? totalCalculatedAmount,
      String? emiRate,
      String? gwCharge,
      String? emiC}) async {
    copyEmibuttonClick.value = true;
    _mfsPaymentTypeRepositoryInterface
        .newEmiPayLink(
      amount: amount,
      totalCalculatedAmount: totalCalculatedAmount,
      name: cusNameController.value.text,
      mobile: cusMobileController.value.text,
      remark: "Merchant",
      email: cusEmailController.value.text,
      bank_name: bankID.value,
      tenure: tenureID.value,
      emi_charge_on: grpChargeBeer.value == 0 ? "0" : "1", //0 cus
      charge: grpPaymentbearByValueCus.value == 1 ? "0" : "1", //0 mer
      send_method: "0",
      rate: emiRate,
    )
        .then((resp) {

      if (resp["result"] == 'success') {
        copyEmibuttonClick.value = false;
        paymentUrl.value = resp["payment_url"];
        paymentURlLoaded.value = true;

        print(paymentUrl.value);

        copyToClipboard(paymentUrl.value);
        clearData();
        // if (Uri.parse(paymentUrl.value).isAbsolute) {
        //   var data = {
        //     "paymentURL": paymentUrl.value,
        //     "title": "Add EMI",
        //   };
        //   Get.toNamed(Routes.WEBVIEW, arguments: data);
        // }
      }
      //Get.toNamed(Routes.EMIDETAILS);

      // userData.value.businessType = businessTypes[0].id!.toString();

      dailyReportLoaded.value = true;
    });
  }
//calculator

  resetAll() {
    firstNumber.value = '0';
    secondNumber.value = '0';
    mathResult.value = '0';
    operator.value = '+';
  }

  changeNegativePositive() {
    if (mathResult.startsWith('-')) {
      mathResult.value = mathResult.value.replaceFirst('-', '');
    } else {
      mathResult.value = '-' + mathResult.value;
    }
  }

  addNumber(String number) {
    if (mathResult.value == '0') return mathResult.value = number;

    if (mathResult.value == '-0') {
      return mathResult.value = '-' + number;
    }

    mathResult.value = mathResult.value + number;
  }

  addDecimalPoint() {
    if (mathResult.contains('.')) return;

    if (mathResult.startsWith('0')) {
      return mathResult.value = '0.';
    } else {
      mathResult.value = mathResult.value + '.';
    }
  }

  Future<void> share() async {
    await SharePlus.instance.share(ShareParams(
      title:
          'EMI Collection Link from ${Get.find<AuthService>().currentUser.value.outletName}',
      text:
          'EMI Collection Link from ${Get.find<AuthService>().currentUser.value.outletName}',
      uri: Uri.parse(paymentUrl.value),
      subject:
          'EMI Collection Link from ${Get.find<AuthService>().currentUser.value.outletName}',
    ));
  }

  selectOperation(String operation) {
    operator.value = operation;
    firstNumber.value = mathResult.value;
    mathResult.value = '0';
  }

  void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.showSnackbar(Ui.SuccessSnackBar(
        message: 'Payment link Copied'.tr, title: 'Success'.tr));
  }

  deletedLastEntry() {
    if (mathResult.value.replaceAll('-', '').length > 1) {
      mathResult.value = mathResult.substring(0, mathResult.value.length - 1);
    } else {
      mathResult.value = '0';
    }
  }

  calculateResult() {
    double num1 = double.parse(firstNumber.value);
    double num2 = double.parse(mathResult.value);

    secondNumber.value = mathResult.value;

    switch (operator.value) {
      case '+':
        mathResult.value = '${num1 + num2}';
        break;

      case '-':
        mathResult.value = '${num1 - num2}';
        break;

      case 'x':
        mathResult.value = '${num1 * num2}';
        break;

      case '/':
        mathResult.value = '${num1 / num2}';
        break;

      default:
        return;
    }

    if (mathResult.value.endsWith('.0')) {
      mathResult.value =
          mathResult.value.substring(0, mathResult.value.length - 2);
    }
  }
}

class CardModel {
  String? name;
  int? id;
  CardModel(this.name, this.id);
}
