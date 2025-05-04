import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:paystation/app/models/cashback_offer_model.dart';
import 'package:paystation/app/models/package_model.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/home/controllers/home_controller.dart';
import 'package:paystation/app/modules/recharge/repo/interface.dart';
import 'package:paystation/app/modules/recharge/repo/recharge_repository.dart';
import 'package:paystation/app/modules/recharge/widgets/amount_recharge_widget.dart';
import 'package:paystation/app/modules/recharge/widgets/bundle_widget.dart';
import 'package:paystation/app/modules/recharge/widgets/cash_back_widget.dart';
import 'package:paystation/app/modules/recharge/widgets/internet_packages_widget.dart';
import 'package:paystation/app/modules/recharge/widgets/minute_packages_widget.dart';
import 'package:paystation/app/modules/recharge/widgets/special_rate_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class RechargeController extends GetxController {
  //TODO: Implement RechargeController
  final RechargeRepositoryInterface _rechargeRepositoryInterface =
      RechargeRepository();
  final count = 1.obs;
  final selectedOperator = 10.obs;
  final box = GetStorage().obs;
  final addNumberWidgets = [].obs;
  final contactListClicked = false.obs;
  final rechargeNumber = ''.obs;
  final amount = ''.obs;
  final ref = ''.obs;
  final pinNumber = ''.obs;
  final simOperator = ''.obs;
  final simOperatorLogo = ''.obs;
  final mobileNumberFocus = FocusNode().obs;
  final amountFocusFocus = FocusNode().obs;
  final pinFocusFocus = FocusNode().obs;
  final number_type = 'Prepaid'.obs;
  final internetPackage = <PackageModel>[].obs;
  final internetLoaded = false.obs;
  final minutePackage = <PackageModel>[].obs;
  final minuteLoaded = false.obs;
  final specialRatePackage = <PackageModel>[].obs;
  final specialRateLoaded = false.obs;
  final bundlePackage = <PackageModel>[].obs;
  final bundleLoaded = false.obs;
  final contactLoad = false.obs;
  final cashBackOffer = CashBackReportModel().obs;
  final paymentUrl = ''.obs;
  final paymentURlLoaded = false.obs;
  final cashBackPackageName = ''.obs;
  final cashBackValidaity = ''.obs;
  final cashBackAmount = ''.obs;
  final cashBackOfferLoaded = true.obs;
  final autoFocus = true.obs;
  final contacts = <Contact>[].obs;
  final contactsResult = <Contact>[].obs;
  final contactLoaded = false.obs;
  final searchString = "".obs;
  final amountController = TextEditingController().obs;
  final rechargeNumberController = TextEditingController().obs;
  late TextEditingController simLogoController;
  late TextEditingController pinController;
  final searchController = TextEditingController().obs;

  final amountOfferList = <PackageModel>[].obs;
  final amountOfferListLoaded = true.obs;
  final alphabetList = [
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
    'M',
    'N',
    'O',
    'P',
    'Q',
    'R',
    'S',
    'T',
    'U',
    'V',
    'W',
    'X',
    'Y',
    'Z'
  ].obs;
  final alphabetFoundList = [].obs;
  final amountOffer = PackageModel().obs;
  final amountOfferFound = false.obs;

  final commission = ''.obs;

  final currentIndex = 0.obs;

  final keyboardText = ''.obs;

  final keyboardType = ''.obs;

  final pages = [
    AmountRechargeWidget(),
    CashBackPackageWidget(),
    InternetPackageWidget(),
    MinutePackageWidget(),
    BundlePackageWidget(),
    SpecialRatePackageWidget(),
  ];

  @override
  void onInit() {
    rechargeNumberController.value = TextEditingController();
    simLogoController = TextEditingController();
    pinController = TextEditingController();

    final searchString = "".obs;
    // getPhoneContact();
    //gntacts();
    getCashBackOffer();
    cashBackAmount.value = '';
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void dispose() {
    // TODO: implement dispose

    mobileNumberFocus.value.dispose();
    amountFocusFocus.value.dispose();
    pinFocusFocus.value.dispose();
    amountOfferListLoaded.value = false;

    rechargeNumberController.value.clear();
    simLogoController.clear();
    pinController.clear();

    rechargeNumber.value = '';
    rechargeNumber.update((val) {});

    simOperator.value = '';
    simOperator.update((val) {});
    simOperatorLogo.value = '';
    simOperatorLogo.update((val) {});
    number_type.value = '';
    pinNumber.value = '';

    super.dispose();
  }

  @override
  void onClose() {}

  void increment() {
    if (count.value < 5) {
      count.value++;
    }
  }

  onKeyboardTap(String value) {
    keyboardText.value = keyboardText.value + value;
  }

  Widget get currentPage => pages[currentIndex.value];

  void changePage(int page) {
    currentIndex.value = page;
  }

  getPaymentCollectionUrl() async {

    Map dataMap = {
      "number": rechargeNumberController.value.text,
      "amount": amountController.value.text,
      "operator": simOperator.value,
      "number_type": number_type.value,
      "pin": "123456",
      "remark": "Merchant"
    };
    Get.back();
    Ui.customLoaderDialog();
    RechargeRepository()
        .getPaymentCollectionUrl(
      amount: amountController.value.text,
      name: Get.find<AuthService>().currentUser.value.customerName!,
      phone: Get.find<AuthService>().currentUser.value.mobileNumber!,
      email: Get.find<AuthService>().currentUser.value.customerName!,
      desc: "Recharge from merchant guest payment link",
      service: "Recharge",
      charge: "0",
      type: "Recharge",
    )
        .then((resp) {
      Get.back();
      if (resp['status'] == 'success') {
        paymentUrl.value = resp['payment_url'];
        paymentURlLoaded.value = true;
        refresh();

        if (Uri.parse(paymentUrl.value).isAbsolute) {
          Get.toNamed(Routes.RECHARGEWEBVIEW, arguments: {
            'paymentURL': paymentUrl.value,
            'title': 'Recharge Payment',
            "data": dataMap
          });
        }
      } else if (resp["result"] == "failed") {
        Get.showSnackbar(
            Ui.ErrorSnackBar(message: resp["message"], title: 'Error'.tr));
      }
    });
  }

  rechargeFromWeb(
      rechargeNumber, amount, simOperator, number_type, pinNumber, ref) async {
    print(rechargeNumber);
    print(amount);
    print(number_type);
    print(simOperator);
    print(pinNumber);
    // Get.focusScope!.unfocus();
    // pinFocusFocus.dispose();
    Ui.customLoaderDialog();

    RechargeRepository()
        .recharge(
            rechargeNumber, amount, simOperator, number_type, pinNumber, ref)
        .then((resp) {
      print('Recharge Response :  $resp');

      if (resp['result'] == 'failed') {
        Map data = {
          "status_code": resp['status_code'].toString(),
          "result": resp['result'],
          "message": resp['message'],
          "number": rechargeNumber,
          "amount": amount,
          "simOperator": simOperator,
          "number_type": number_type,
          "ref": ref,
        };
        //
        Get.offNamed(Routes.RECHARGEFAILEDGATEWAY, arguments: data);

        Get.find<HomeController>().getBalance();
        Get.find<HomeController>().getDashBoardWithoutLoadReport();
      } else {
        // refresh();
        Map data = {
          "status_code": resp['status_code'].toString(),
          "result": resp['result'],
          "message": resp['message']
        };
        // NotificationLocal.showBigTextNotification(title: "Recharge Success", body: resp['message'], fln: flutterLocalNotificationsPlugin);
        Get.offNamed(Routes.RECHARGESUCCESS, arguments: data);
        Get.find<HomeController>().getBalance();
        Get.find<HomeController>().getDashBoardWithoutLoadReport();
      }
    });
  }

  getPhoneContact() async {
    contactLoad.value = true;
    box.value.remove('contactbook');
    if (await FlutterContacts.requestPermission()) {
      // Get all contacts (lightly fetched)
      List<Contact> contacts = await FlutterContacts.getContacts();

      // Get all contacts (fully fetched)
      contacts = await FlutterContacts.getContacts(
          withProperties: true, withPhoto: false);

      // Get contact with specific ID (fully fetched)

      print("my all contact are $contacts");

      contactsResult.value = contacts;
      await box.value.write('contactbook', contacts);
      print(
          "hlw bro ***********************${GetStorage().read('contactbook')}");
      contactLoad.value = false;

      contactListClicked.value = true;
    }
  }

  List<Contact> get filteredContacts {
    return contactsResult.value.where((contact) {
      final name = contact.displayName.toLowerCase();
      final number = contact.phones.isEmpty
          ? "000"
          : contact.phones.first.toString().toLowerCase();
      final searchTerm = searchString.value.toLowerCase();
      if (searchString.value.isNum) {
        return number.contains(searchTerm);
      } else {
        return name.contains(searchTerm);
      }
    }).toList();
  }

  getOfferList(String operatorId) async {
    amountFocusFocus.value.requestFocus();
    Ui.customLoaderDialog();
    _rechargeRepositoryInterface.getAmountOffer(operatorId).then((resp) {
      amountOfferList.value = resp;
      amountOfferListLoaded.value = true;
      Get.back();
    });
  }

  amountCheck() {
    amountOfferFound.value = false;
    amountOffer.value = PackageModel();
    for (var item in amountOfferList) {
      if (item.offerAmount.toString() == amountController.value.text) {
        amountOfferFound.value = true;
        amountOffer.value = item;
      }
    }
    print(amountOfferFound.value);
  }

  void setSearchText(String text) {
    searchString.value = text;
  }

  addAlphabet() {
    for (int index = 0; index < alphabetList.length; index++) {
      for (var item in contacts) {
        //  print(item);
        if (item.displayName[0].toUpperCase() == alphabetList[index]) {
          alphabetFoundList.add(alphabetList[index]);
          break;
        }
      }
    }
  }

  getStoredData() {
    print("hlw contact");
    contactsResult.clear();
    try {
      contactsResult.value = GetStorage()
          .read('contactbook')
          .map((e) => Contact.fromJson(e))
          .toList()
          .cast<Contact>();
    } catch (e) {
      contactsResult.value = GetStorage().read('contactbook');
    }

    contactListClicked.value = true;
  }

  getCashBackOffer() async {
    var oparetor = simOperator.value;
    cashBackOfferLoaded.value = false;
    _rechargeRepositoryInterface.getCashBackOffer(oparetor).then((resp) {
      cashBackOffer.value = resp;
      cashBackOfferLoaded.value = true;
    });
  }

  tryRechargeAgain(
      {String? amount,
      String? simOperatorr,
      String? number,
      String? numberType}) async {
    amountController.value.text = amount!;
    simOperator.value = simOperatorr!;
    rechargeNumber.value = number!;
    number_type.value = numberType!;
    _rechargeRepositoryInterface
        .getCommission(amount!, simOperatorr!)
        .then((resp) {
      if (resp['result'] == 'success') {
        commission.value = double.parse(resp['commission']).toStringAsFixed(2);
        print("commission.value");
        print(commission.value);

        if (number!.length == 11) {
          if (double.parse(amountController.value.text) <=
              double.parse(
                  Get.find<HomeController>().balance.value.toString())) {
            Get.back();
            Get.offNamed(Routes.RECHARGEPIN);
          } else {
            Get.showSnackbar(Ui.ErrorSnackBar(
                message: 'Your Balance is less than your recharge amount.'.tr,
                title: 'Error'.tr));
          }
        } else {
          Get.showSnackbar(Ui.ErrorSnackBar(
              message: 'Please provide valid phone number'.tr,
              title: 'Error'.tr));
        }
      }
    });
  }

  getCommission() async {
    _rechargeRepositoryInterface
        .getCommission(amountController.value.text, simOperator.value)
        .then((resp) {
      if (resp['result'] == 'success') {
        commission.value = double.parse(resp['commission']).toStringAsFixed(2);
        print("commission.value");
        print(commission.value);

        if (rechargeNumber.value.length == 11) {
          if (double.parse(amountController.value.text) <=
              double.parse(
                  Get.find<HomeController>().balance.value.toString())) {
            Get.toNamed(Routes.RECHARGEPIN);
          } else {
            showDialog(
                context: Get.context!,
                builder: (BuildContext context) {
                  return AlertDialog(
                      contentPadding: EdgeInsets.zero,
                      content: SizedBox(
                        height: Get.size.width - 100,
                        width: Get.size.width,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "You don't have sufficient balance".tr,
                              ),
                              Text(
                                "Do you want to continue?".tr,
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              Text(
                                "Your balance is ${Get.find<HomeController>().balance} Tk",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4.0,
                                      vertical: 4,
                                    ),
                                    child: BlockButtonWidget(
                                      width: Get.width * .3,
                                      onPressed: () {
                                        Get.back();
                                      },
                                      color: Colors.red,
                                      text: Text(
                                        'Cancel'.tr,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 4.0, vertical: 4),
                                    child: BlockButtonWidget(
                                      width: Get.width * .3,
                                      onPressed: () {
                                        getPaymentCollectionUrl();
                                      },
                                      color: Get.theme.primaryColor,
                                      text: Text(
                                        'Continue'.tr,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      )
                      // actions: <Widget>[

                      // ],
                      );
                });
            // Get.showSnackbar(Ui.ErrorSnackBar(message: "You don't have sufficient balance".tr, title: 'Error'.tr));
          }
        } else {
          Get.showSnackbar(Ui.ErrorSnackBar(
              message: 'Please provide valid phone number'.tr,
              title: 'Error'.tr));
        }
      }
    });
  }

//https://shl.com.bd/api/appapi/paystation-pgw-calback-url?status=Successful&invoice_number=202408081131706&trx_id=BH82JD8FLQ
  getContacts() async {
    try {
      // Request contact permission
      if (await FlutterContacts.requestPermission()) {
        // Get all contacts (lightly fetched)
        // contacts.value = await FlutterContacts.getContacts();

        // Get all contacts (fully fetched)
        contacts.value = await FlutterContacts.getContacts(
            withProperties: true, withPhoto: true);

        // Get contact with specific ID (fully fetched)
        //  Contact? contact = await FlutterContacts.getContact(contacts.first.id);

        print('MobileRechargeController.getContacts: ${contacts.first.phones}');

        await addAlphabet();
        // print('MobileRechargeController.alphabet: ${alphabetFoundList[0].contacts!.length}');

        contactLoaded.value = true;
        contactsResult.value = contacts.value;
      }
    } catch (e) {
      rethrow;
    }
  }

  // {status_code: 4, new_balance: 0, message: Recharge Failed. Your Balance 55.265, result: failed, transid: } {status_code: 4, new_balance: 0, message: Recharge Failed. Your Balance 55.265, result: failed, transid: }
  recharge() async {
    print(number_type.value);
    print(rechargeNumberController.value.text);
    print(amountController.value.text);
    print(simOperator.value);
    print(pinNumber.value);
    // Get.focusScope!.unfocus();
    // pinFocusFocus.dispose();
    Ui.customLoaderDialog();

    _rechargeRepositoryInterface
        .recharge(
            rechargeNumberController.value.text,
            amountController.value.text,
            simOperator.value,
            number_type.value,
            pinNumber.value,
            ref.value)
        .then((resp) {
      print('Recharge Response :  $resp');

      if (resp['result'] == 'failed') {
        Get.back();

        // NotificationLocal.showBigTextNotification(title: "Recharge Failed", body: resp['message'], fln: flutterLocalNotificationsPlugin);

        Get.showSnackbar(
            Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
      } else {
        // refresh();
        Map data = {
          "status_code": resp['status_code'].toString(),
          "result": resp['result'],
          "message": resp['message']
        };
        // NotificationLocal.showBigTextNotification(title: "Recharge Success", body: resp['message'], fln: flutterLocalNotificationsPlugin);
        Get.offNamed(Routes.RECHARGESUCCESS, arguments: data);
      }

      Get.find<HomeController>().getBalance();
      Get.find<HomeController>().getDashBoardWithoutLoadReport();
    });
  }

  getInternet(String packageId) async {
    internetLoaded.value = false;
    _rechargeRepositoryInterface
        .getPackages(simOperator.value, packageId)
        .then((resp) {
      internetPackage.value = resp;
      internetLoaded.value = true;
    });
  }

  getMinute(String packageId) async {
    minuteLoaded.value = false;
    _rechargeRepositoryInterface
        .getPackages(simOperator.value, packageId)
        .then((resp) {
      minutePackage.value = resp;
      minuteLoaded.value = true;
    });
  }

  getSpecialRate(String packageId) async {
    specialRateLoaded.value = false;
    _rechargeRepositoryInterface
        .getPackages(simOperator.value, packageId)
        .then((resp) {
      specialRatePackage.value = resp;
      specialRateLoaded.value = true;
    });
  }

  getBundle(String packageId) async {
    bundleLoaded.value = false;
    _rechargeRepositoryInterface
        .getPackages(simOperator.value, packageId)
        .then((resp) {
      bundlePackage.value = resp;
      bundleLoaded.value = true;
    });
  }

  @override
  void refresh() {
    // TODO: implement refresh

    autoFocus.value = true;
    autoFocus.update((val) {});
    rechargeNumberController.value.clear();

    amountController.value.text = '';
    simOperator.value = '';
    simOperatorLogo.value = '';
    number_type.value = '';
    pinNumber.value = '';
    super.refresh();
  }
}
