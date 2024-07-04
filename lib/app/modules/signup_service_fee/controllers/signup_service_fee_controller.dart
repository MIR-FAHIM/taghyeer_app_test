import 'package:get/get.dart';
import 'package:paystation/app/models/registration_payment_info_model.dart';
import 'package:paystation/app/models/service_fee_model.dart';
import 'package:paystation/app/modules/account_setting/repo/account_setting_repository.dart';
import 'package:paystation/app/modules/account_setting/repo/interface.dart';
import 'package:paystation/app/modules/signup_service_fee_confirm/repo/interface.dart';
import 'package:paystation/app/modules/signup_service_fee_confirm/repo/registartion_payment_repository.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class SignupServiceFeeController extends GetxController {
  //TODO: Implement SignupServiceFeeController
  final SignupPaymentRepositoryInterface _paymentRepositoryInterface = RegistartionPaymentRepository();

  final AccountSettingRepositoryInterface _settingRepositoryInterface = AccountSettingRepository();
  final serviceCharge = ServiceFeeModel().obs;
  final serviceLoaded = false.obs;
  final selectedServiceType = ''.obs;
  final selectedServiceCharge = ''.obs;

  final registrationPaymentInfo = RegistrationPaymentInformationModel().obs;

  final mobileNumber = ''.obs;
  final isRegistered = ''.obs;
  @override
  void onInit() {
    super.onInit();
    mobileNumber.value = Get.arguments['mobileNumber'];
    isRegistered.value = Get.arguments['isRegistered'];
    getServiceFeeList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  getServiceFeeList() async {
    // favBillerLoaded.value = false;
    serviceLoaded.value = false;
    _settingRepositoryInterface.getServiceFee().then((resp) {
      serviceLoaded.value = true;
      serviceCharge.value = resp;
      selectedServiceType.value = resp.servicefeedata!.first.serviceFeeTypeId.toString();
      // userData.value.service_fee_type =
      //     serviceCharge[0].service_fee_type_id!.toString();

      // favBillerLoaded.value = true;
    });
  }

  getRegistrationPaymentInfo() async {
    Ui.customLoaderDialog();
    _paymentRepositoryInterface.RegPaymentInfo(mobileNumber.value, selectedServiceType.value).then((resp) {
      registrationPaymentInfo.value = resp;
      if (registrationPaymentInfo.value.result == 'success') {
        if (registrationPaymentInfo.value.paymentStatus == 'unpaid') {
          Get.back();
          Get.toNamed(Routes.SIGNUP_SERVICE_FEE_CONFIRM, arguments: [
            mobileNumber.value,
            registrationPaymentInfo.value,
            selectedServiceCharge.value,
            selectedServiceType.value,
          ]);
          // Get.offAllNamed(Routes.Registration_Payment_View,
          //     arguments: [mobileNumber.value,  registrationPaymentInfo.value.registrationInformation]);
        } else if (registrationPaymentInfo.value.paymentStatus == 'paid') {
          Get.back();
          Get.offAllNamed(Routes.SIGNUP, arguments: [
            mobileNumber.value,
            selectedServiceType.value,
          ]);
          // Get.offAllNamed(Routes.PHONE_VERIFICATION_WTIH_O_T_P, arguments: {
          //   'mobileNumber': mobileNumber.value,
          //   'isRegistered': '0',
          //   'registrationInfo': registrationPaymentInfo.value,
          //   'selectedServiceType': selectedServiceCharge.value,
          //   'selectedServiceTypeId': selectedServiceType.value,
          // });
        }
      } else {
        Get.back();
        //Get.offAllNamed(Routes.SIGNUP_SERVICE_FEE_CONFIRM, arguments: mobileNumber.value);
      }
    });
  }
}
