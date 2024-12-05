//import 'package:contacts_service/contacts_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/cashback_offer_model.dart';
import 'package:paystation/app/models/operator_model.dart';
import 'package:paystation/app/models/package_model.dart';

import 'package:paystation/app/modules/home/controllers/home_controller.dart';
import 'package:paystation/app/modules/inbox/controllers/inbox_controller.dart';
import 'package:paystation/app/modules/recharge/widgets/amount_recharge_widget.dart';
import 'package:paystation/app/modules/recharge/widgets/bundle_widget.dart';
import 'package:paystation/app/modules/recharge/widgets/cash_back_widget.dart';
import 'package:paystation/app/modules/recharge/widgets/internet_packages_widget.dart';
import 'package:paystation/app/modules/recharge/widgets/minute_packages_widget.dart';

import 'package:paystation/app/modules/recharge/widgets/special_rate_widget.dart';

import 'package:paystation/app/routes/app_pages.dart';

import 'package:paystation/common/ui.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import '../../../../../main.dart';
import '../../../../services/auth_service.dart';
import 'package:get_storage/get_storage.dart';

class SMSController extends GetxController {
  //TODO: Implement RechargeController

  final count = 1.obs;
  final alphabetFoundList = [].obs;
  final addNumberWidgets = [].obs;
  final seeOffer = false.obs;
  final rechargeClick = false.obs;
  final searchStart = false.obs;
  final rechargeNumber = ''.obs;
  final amount = ''.obs;
  final pinNumber = ''.obs;
  final simOperator = ''.obs;
  final simOperatorLogo = ''.obs;
  final robiOfferAmount = ''.obs;
  final robiOfferCusComission = ''.obs;
  final robiOfferName = ''.obs;
  final robiOfferID = ''.obs;
  final robiOfferAdminComission = ''.obs;
  final robiOfferComission = ''.obs;
  final robiRechargeCom = ''.obs;

  final number_type = 'Prepaid'.obs;

  final internetPackage = <PackageModel>[].obs;
  final internetLoaded = false.obs;
  final minutePackage = <PackageModel>[].obs;
  final minuteLoaded = false.obs;
  final specialRatePackage = <PackageModel>[].obs;
  final specialRateLoaded = false.obs;
  final bundlePackage = <PackageModel>[].obs;
  final bundleLoaded = false.obs;
  final box = GetStorage().obs;

  final cashBackOffer = CashBackReportModel().obs;
  final contacts = <Contact>[].obs;
  final contactsResult = <Contact>[].obs;
  final contactLoaded = false.obs;
  final cashBackPackageName = ''.obs;
  final cashBackValidaity = ''.obs;
  final cashBackAmount = ''.obs;

  final cashBackOfferLoaded = true.obs;

  final autoFocus = true.obs;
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

  final mobileNumberFocus = FocusNode().obs;
  final amountFocusFocus = FocusNode().obs;
  final pinFocusFocus = FocusNode().obs;

  final amountOfferList = <PackageModel>[].obs;

  final amountOfferListLoaded = true.obs;
  final selected = false.obs;
  final rechargeLoad = false.obs;
  final pinPage = false.obs;
  final prepaid = true.obs;

  final contactLoad = false.obs;

  final amountOffer = PackageModel().obs;
  final amountOfferFound = false.obs;
  final contactListClicked = false.obs;
  final loading = false.obs;
  final commission = ''.obs;
  final amountController = TextEditingController().obs;
  final rechargeNumberController = TextEditingController().obs;
  final simLogoController = TextEditingController().obs;
  final pinController = TextEditingController().obs;
  final searchController = TextEditingController().obs;
  //TextEditingController pinController = TextEditingController();
  final currentIndex = 0.obs;

  final keyboardText = ''.obs;
  final searchString = "".obs;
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
    // getPhoneContact();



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
    simLogoController.value.clear();
    pinController.value.clear();

    rechargeNumber.value = '';
    rechargeNumber.update((val) {});
    amountController.value.text = '';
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

  getOperatorId(code) {
    operatorLogos.forEach((element) {
      if (element.name == code) {
        simOperator.value = element.id!.toString();
        print("my sim operator id is ${simOperator.value}");
      }
    });
    return simOperator.value;
  }

  onKeyboardTap(String value) {
    keyboardText.value = keyboardText.value + value;
  }

  Widget get currentPage => pages[currentIndex.value];

  void changePage(int page) {
    currentIndex.value = page;
  }

  // addAlphabet() {
  //   for (int index = 0; index < alphabetList.length; index++) {
  //     for (var item in contacts) {
  //       //  print(item);
  //       if (item.displayName[0].toUpperCase() == alphabetList[index]) {
  //         alphabetFoundList.add(alphabetList[index]);
  //         break;
  //       }
  //     }
  //   }
  // }


  List<String?> extractNumbersFromString(String input) {
    RegExp regExp = RegExp(r'\d+');
    return regExp.allMatches(input).map((match) => match.group(0)).toList();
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

  void setSearchText(String text) {
    searchString.value = text;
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

  getContacts() async {
    print("hlw bro contact");
    try {
      // Request contact permission
      if (await FlutterContacts.requestPermission()) {
        // Get all contacts (lightly fetched)
        // contacts.value = await FlutterContacts.getContacts();
        print("contact list working here");

        // Get all contacts (fully fetched)
        contacts.value = await FlutterContacts.getContacts(
            withProperties: true, withPhoto: true);

        // Get contact with specific ID (fully fetched)
        //  Contact? contact = await FlutterContacts.getContact(contacts.first.id);

        print('MobileRechargeController.getContacts: ${contacts.first.phones}');

        //  await addAlphabet();
        // print('MobileRechargeController.alphabet: ${alphabetFoundList[0].contacts!.length}');

        contactLoaded.value = true;
        contactsResult.value = contacts.value;
      }
    } catch (e) {
      rethrow;
    }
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
