import 'package:get/get.dart';
import 'package:paystation/app/modules/auth/local_auth/controller/local_auth_controller.dart';



class LocalAuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LocalAuthController>(
          () => LocalAuthController(),
    );
  }
}