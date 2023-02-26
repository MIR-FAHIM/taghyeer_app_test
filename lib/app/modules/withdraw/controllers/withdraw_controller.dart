import 'package:get/get.dart';
import 'package:paystation/app/models/user_bank_information_model.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/withdraw/widgets/bankSelectWidget.dart';
import 'package:paystation/app/modules/withdraw/widgets/banks_widget.dart';
import 'package:paystation/app/modules/withdraw/widgets/mobile_banking_widget.dart';
import 'package:paystation/app/modules/withdraw/views/successful_view.dart';
import 'package:paystation/app/modules/withdraw/views/withdraw_amount.dart';
import 'package:paystation/app/modules/bank_information/repo/bank_info_repo.dart';
import 'package:flutter/material.dart';
import 'package:paystation/app/modules/withdraw/repo/withdraw_repository.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/custom_data.dart';
import 'package:paystation/common/ui.dart';
import 'package:pinput/pinput.dart';

class WithdrawController extends GetxController {
  //TODO: Implement WithdrawController

  final selectedIndex = 0.obs;
  final bodyPageIndex = 0.obs;
  final userBankInformation = <UserBankInformationModel>[].obs;
  final userBankInfoLoaded = false.obs;
  final page = [BanksWidget(), MobileBanksWidget()].obs;

  final selectedBankInfo = UserBankInformationModel().obs;

  TextEditingController withdrawController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  late FocusNode withdrawFocusFocus;

  final bodyWidget = [BankSelectWidget(), WithdrawAmount(), WithdrawSuccessView()].obs;
  @override
  Future<void> onInit() async {
    withdrawFocusFocus = FocusNode();
    await getUserBankInfo();
    super.onInit();
  }

  Future getUserBankInfo() async {
    BankInfoRepository().getBankInfo().then((resp) {
      userBankInformation.value = resp;
      userBankInfoLoaded.value = true;
    });
  }

  Future withdrawMoney() async {
    Ui.customLoaderDialog();
    WithdrawRepository().withdrawMoney(selectedBankInfo.value.id!.toString(), withdrawController.text, pinController.text).then((resp) {
      Get.back();
      if (resp['result'] == 'success') {
        withdrawController.clear();
        pinController.clear();
        Get.toNamed(Routes.WITHDRAW_SUCCESS);
      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
      }
    }).catchError((onError) {
      Get.back();
    });
  }

  @override
  void refresh() {
    // TODO: implement refresh
    withdrawController.clear();
    super.refresh();
  }

  showPinPopup() {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(fontSize: 20, color: Color.fromRGBO(30, 60, 87, 1), fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: Get.theme.primaryColor),
      borderRadius: BorderRadius.circular(8),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        color: const Color.fromRGBO(234, 239, 243, 1),
      ),
    );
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
                        '$uniCodeTk ${withdrawController.text}',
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
                          controller: pinController,
                          cursorColor: const Color(0xFF652981),
                          textAlign: TextAlign.center,
                          maxLength: 6,
                          decoration: InputDecoration(
                            counterText: "",
                            filled: true,
                            fillColor: Colors.white,
                            border: InputBorder.none,
                            hintText: 'Enter PIN here'.tr,
                            hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                            focusColor: const Color(0xFF652981),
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
                  onPressed: () {
                    if (pinController.text.isNotEmpty) {
                      withdrawMoney();
                    } else {
                      Get.showSnackbar(Ui.ErrorSnackBar(message: 'Please Enter Your PIN No'.tr, title: 'Error'.tr));
                    }
                  },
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
