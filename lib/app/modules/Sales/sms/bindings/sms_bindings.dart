import 'package:get/get.dart';
import 'package:paystation/app/modules/settings/controllers/language_controller.dart';
import 'package:paystation/app/modules/Sales/sms/controller/sms_controller.dart';

class SMSBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SMSController>(
      () => SMSController(),
    );
  }
}
