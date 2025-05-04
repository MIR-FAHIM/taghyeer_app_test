import 'package:get/get.dart';
import 'package:paystation/app/modules/benificiary/controller/benificiary_controller.dart';



class BenificiaryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BenificiaryController>(
          () => BenificiaryController(),
    );
  }
}
