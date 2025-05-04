import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/bank_model.dart';
import 'package:paystation/app/modules/bank_information/controllers/interface.dart';
import 'package:paystation/app/modules/bank_information/repo/bank_info_repo.dart';
import 'package:paystation/app/modules/bank_information/repo/interface.dart';
import 'package:paystation/app/modules/withdraw/controllers/withdraw_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';

class BankInformationController extends GetxController implements BankInformationControllerInterface {
  //TODO: Implement BankInformationController
  final BankInfoRepositoryInterface _bankInfoRepositoryInterface = BankInfoRepository();
  final bankList = <BankModel>[].obs;
  final bankModel = BankModel().obs;
  final bankListLoaded = false.obs;
  final selectedBankId = ''.obs;
  final selectedaccountId = ''.obs;
  // final bankAccountHolderName = ''.obs;
  // final bankAccountNo = ''.obs;
  // final bankRouting = ''.obs;
  //
  final bankAccountController = TextEditingController().obs;
  final changeBankAccountController = TextEditingController().obs;

  final accountNoController = TextEditingController().obs;

  TextEditingController routingController = TextEditingController();

  final paymentMethod = 'Bank'.obs;
  final mobileBank = ''.obs;

  late FocusNode accountNameFocus;
  late FocusNode accountNoFocus;
  late FocusNode routingFocus;
  late GlobalKey<FormState> formkey;
  @override
  void onInit() {
    formkey = GlobalKey<FormState>();
    bankAccountController.value.text = Get.find<AuthService>().currentUser.value.customerName! ;

    getBankList();
    accountNameFocus = FocusNode();
    accountNoFocus = FocusNode();
    routingFocus = FocusNode();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void dispose() {
    // TODO: implement dispose

    accountNameFocus.dispose();
    accountNoFocus.dispose();
    routingFocus.dispose();

    super.dispose();
  }

  @override
  Future getBankList() async {
    _bankInfoRepositoryInterface.getBankList().then((resp) {
      bankList.value = resp;
      selectedBankId.value = bankList[0].id!.toString();
      bankModel.value = bankList.value[0];
      bankListLoaded.value = true;
    });
  }

  @override
  Future saveBankDetails() async {
    Get.focusScope!.unfocus();
    Ui.customLoaderDialog();
    _bankInfoRepositoryInterface.saveBankInfo(selectedBankId.value, bankAccountController.value.text, accountNoController.value.text, routingController.text).then((resp) {
      Get.back();
      if (resp['result'] == 'success') {
        Get.showSnackbar(Ui.SuccessSnackBar(
            message: resp['message'], title: 'Success'.tr));
        refresh();
        Get.back();
        Get.toNamed(Routes.WITHDRAW);
      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
      }
    });
  }
  @override
  Future editBankDetails({String? selectAcccountId,String? accountName,String? accountNo,String? routingNo,}) async {
    Get.focusScope!.unfocus();
    print("my info are $selectAcccountId, $accountName ");
    Ui.customLoaderDialog();
    _bankInfoRepositoryInterface.editBankInfo(selectAcccountId.toString(), accountName!, accountNo!, routingNo!).then((resp) {
      Get.back();
      print("bank update response is ${resp['result']}");
      if (resp['result'] == 'success') {
        Get.find<WithdrawController>().getUserBankInfo();
        refresh();
        Get.back();
        Get.toNamed(Routes.WITHDRAW);
        //buildSuccessDialog();
      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
      }
    });
  }
  @override
  Future deleteBankDetails(String selectAcccountId) async {
    Get.focusScope!.unfocus();
    Ui.customLoaderDialog();
    _bankInfoRepositoryInterface.deleteBankInfo(selectAcccountId.toString()).then((resp) {
      Get.back();
      if (resp['result'] == 'success') {
        Get.find<WithdrawController>().getUserBankInfo();
        Get.toNamed(Routes.WITHDRAW);

      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
      }
    });
  }
  @override
  buildSuccessDialog({String? selectAcccountId,String? accountName,String? accountNo,String? routingNo,}) {
    return Get.defaultDialog(
        title: '',
        titlePadding: const EdgeInsets.only(left: 20, right: 20),
        contentPadding: const EdgeInsets.all(10),
        radius: 8,
        content: Container(
          width: Get.size.width,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: Text(
              'Bank info success'.tr,
              style:  TextStyle(
                fontSize: 15,
                color: AppColors.themeAppColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              editBankDetails(selectAcccountId:selectAcccountId,
                accountName:accountName,
                accountNo:accountNo,
                routingNo:routingNo);


            },
            child: Container(
              decoration: Ui.getBoxDecoration(color:  AppColors.themeAppColor, radius: 8),
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8, top: 5, bottom: 5),
                child: Center(
                  child: Text(
                    'Continue'.tr,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          )
        ]);
  }
  buildSuccessDialogForAddAccount() {
    return Get.defaultDialog(
        title: '',
        titlePadding: const EdgeInsets.only(left: 20, right: 20),
        contentPadding: const EdgeInsets.all(10),
        radius: 8,
        content: Container(
          width: Get.size.width,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: Text(
              'Bank info success'.tr,
              style:  TextStyle(
                fontSize: 15,
                color: AppColors.themeAppColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              saveBankDetails();


            },
            child: Container(
              decoration: Ui.getBoxDecoration(color:  AppColors.themeAppColor, radius: 8),
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8, top: 5, bottom: 5),
                child: Center(
                  child: Text(
                    'Continue'.tr,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          )
        ]);
  }

  @override
  void refresh() {
    // TODO: implement refresh

    selectedBankId.value = '';
    selectedBankId.update((val) {});

    bankAccountController.value.clear();
    accountNoController.value.clear();
    routingController.clear();

    super.refresh();
  }
}
