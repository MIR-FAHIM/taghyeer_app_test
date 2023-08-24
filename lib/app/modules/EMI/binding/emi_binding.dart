import 'package:get/get.dart';
import 'package:paystation/app/modules/EMI/controller/emi_controller.dart';


class EMIBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EMIController>(
          () => EMIController(),
    );
  }
}
