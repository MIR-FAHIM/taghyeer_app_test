import 'package:get/get.dart';
import 'package:paystation/app/modules/rtn/controller/rtn_controller.dart';


class RtnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RtnController>(
          () => RtnController(),
    );
  }
}
