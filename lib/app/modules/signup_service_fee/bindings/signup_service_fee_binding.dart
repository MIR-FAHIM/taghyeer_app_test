import 'package:get/get.dart';

import '../controllers/signup_service_fee_controller.dart';

class SignupServiceFeeBinding extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<SignupServiceFeeController>(
      () => SignupServiceFeeController(),
    );
  }
}
