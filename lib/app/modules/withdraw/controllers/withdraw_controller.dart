import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:paystation/app/models/mfs_list_model.dart';
import 'package:paystation/app/models/user_bank_information_model.dart';
import 'package:paystation/app/modules/add_balance/repo/mfsPayment_type_repositoy.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/withdraw/widgets/bankSelectWidget.dart';
import 'package:paystation/app/modules/withdraw/widgets/banks_widget.dart';
import 'package:paystation/app/modules/withdraw/widgets/mobile_banking_widget.dart';
import 'package:paystation/app/modules/withdraw/views/successful_view.dart';
import 'package:paystation/app/modules/withdraw/views/withdraw_amount.dart';
import 'package:paystation/app/modules/bank_information/repo/bank_info_repo.dart';
import 'package:flutter/material.dart';
import 'package:paystation/app/modules/withdraw/repo/withdraw_repository.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
//import 'package:pinput/pinput.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

class WithdrawController extends GetxController {
  //TODO: Implement WithdrawController
  final gateWay = ''.obs;
  final selectedIndex = 0.obs;
  final contactListClicked = false.obs;
  final searchString = "".obs;
  final bodyPageIndex = 0.obs;
  final number_type = 'Prepaid'.obs;
  final amountOfferFound = false.obs;
  final imageUrl = ''.obs;
  final userBankInformation = <UserBankInformationModel>[].obs;
  final userBankInfoLoaded = false.obs;
  final page = [BanksWidget(), MobileBanksWidget()].obs;
  final contactsResult = <Contact>[].obs;
  final selectedBankInfo = UserBankInformationModel().obs;
  final currentTabIndex = 0.obs;
  final box = GetStorage().obs;
  final mobileNumber = ''.obs;
  final count = 1.obs;
  final pinFocusFocus = FocusNode().obs;
  final alphabetFoundList = [].obs;
  final addNumberWidgets = [].obs;
  final keyboardText = ''.obs;
  final pinNumber = ''.obs;
  final simOperator = ''.obs;
  final simOperatorLogo = ''.obs;
  final keyboardType = ''.obs;
  final searchStart = false.obs;
  final contactLoad = false.obs;
  final paymentTypesMFS = <MFSListModel>[].obs;

  final amount = ''.obs;

  final withdrawController = TextEditingController().obs;
  final pinController = TextEditingController().obs;
  final numberController = TextEditingController().obs;
  final amountController = TextEditingController().obs;
  TextEditingController searchController = TextEditingController();
//  final numberController = TextEditingController().obs;
  late FocusNode withdrawFocusFocus;

  final bodyWidget =
      [BankSelectWidget(), WithdrawAmount(), WithdrawSuccessView()].obs;
  @override
  Future<void> onInit() async {
    withdrawFocusFocus = FocusNode();
    await getPaymentType();
    await getUserBankInfo();
    super.onInit();
  }

  Future getUserBankInfo() async {
    BankInfoRepository().getBankInfo().then((resp) {
      userBankInformation.value = resp;
      userBankInfoLoaded.value = true;
    });
  }

  getMbankCode(name) {
    return paymentTypesMFS
        .where((p) => p.name == name)
        .toList()[0]
        .id
        .toString();
  }

  moneyTransferController({accountNo, gatewayID}) async {
    String gateWayCode = getMbankCode(gatewayID);
    if (accountNo.toString().contains("+88")) Ui.customLoaderDialog();
    WithdrawRepository()
        .moneyTransfer(accountNo, withdrawController.value.text,
            gateWayCode.toString(), pinController.value.text)
        .then((resp) {
      print("money transfr res is controller ${resp['result']}");

      if (resp['result'] == 'success') {
        Get.offNamed(Routes.WITHDRAW_SUCCESS, arguments: [resp['message']]);
        numberController.value.clear();
        withdrawController.value.clear();
        pinController.value.clear();

        //  Get.showSnackbar(Ui.SuccessSnackBar(message: resp['message'], title: 'Success'.tr));
      } else {
        // Get.toNamed(Routes.WITHDRAW_SUCCESS,arguments: [resp['message']]);
        // Get.showSnackbar(Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
        numberController.value.clear();
        withdrawController.value.clear();
        pinController.value.clear();
        Get.offNamed(Routes.MBANKINGFAIL, arguments: [resp['message']]);
      }
    }).catchError((onError) {});
  }

  void setSearchText(String text) {
    searchString.value = text;
  }

  getPaymentType() async {
    mfsPaymentTypeRepository().getMfsType().then((resp) {
      paymentTypesMFS.value = resp;

      return resp;
    });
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

  getStoredData() {
    contactsResult.clear();
    print("store data");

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

//
  getPhoneContact() async {
    box.value.remove('contactbook');
    contactLoad.value = true;
    if (await FlutterContacts.requestPermission()) {
      // Get all contacts (lightly fetched)
      List<Contact> contacts = await FlutterContacts.getContacts();

      // Get all contacts (fully fetched)
      contacts = await FlutterContacts.getContacts(
          withProperties: true, withPhoto: false);

      // Get contact with specific ID (fully fetched)

      // print("my all contact are ${jsonDecode(source)}");

      contactsResult.value = contacts;
      await box.value.write('contactbook', contacts);
      print(
          "hlw bro ***********************${GetStorage().read('contactbook')}");
      contactLoad.value = true;

      contactListClicked.value = true;
    }
  }

  Future withdrawMoney() async {
    Ui.customLoaderDialog();
    WithdrawRepository()
        .withdrawMoney(selectedBankInfo.value.id!.toString(),
            withdrawController.value.text, pinController.value.text)
        .then((resp) {
      Get.back();
      if (resp['result'] == 'success') {
        withdrawController.value.clear();
        pinController.value.clear();
        Get.offNamed(Routes.WITHDRAW_SUCCESS, arguments: [resp['message']]);
      } else {
        Get.offNamed(Routes.MBANKINGFAIL, arguments: [resp['message']]);
      }
    }).catchError((onError) {
      Get.back();
    });
  }

  @override
  void refresh() {
    // TODO: implement refresh
    withdrawController.value.clear();
    super.refresh();
  }

  showPinPopup({accountNo, gateWay, type}) {
    return showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          content: SizedBox(
            height: Get.size.width * .58,
            width: Get.size.width,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: size.width * .03,
                  ),
                  Text(
                    'Enter your PIN number to confirm'.tr,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(
                    height: size.width * .1,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Amount'.tr,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        '$uniCodeTk ${withdrawController.value.text}',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: size.width * .1,
                  ),
                  Container(
                      width: size.width,
                      //  height: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            width: 1,
                            color: Colors.grey,
                          )),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5.0),
                        child: TextFormField(
                          obscureText: true,
                          controller: pinController.value,
                          cursorColor:  AppColors.themeAppColor,
                          textAlign: TextAlign.center,
                          maxLength: 6,
                          decoration: InputDecoration(
                            counterText: "",
                            filled: true,
                            fillColor: Colors.white,
                            border: InputBorder.none,
                            hintText: 'Enter PIN here'.tr,
                            hintStyle: const TextStyle(
                                color: Colors.grey, fontSize: 15),
                            focusColor:  AppColors.themeAppColor,
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                      )),
                ],
              ),
            ),
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    width: size.width * .35,
                    height: 40,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          width: 1,
                          color: Get.theme.primaryColor,
                        )),
                    child: Center(
                      child: Text(
                        'Cancel'.tr,
                        style: TextStyle(
                          color: Get.theme.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
                BlockButtonWidget(
                  width: size.width * .35,
                  onPressed: () {},
                  color: Get.theme.primaryColor,
                  text: Text(
                    'Confirm'.tr,
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }
}
