import 'package:get/get.dart';
import '../../home/controllers/home_controller.dart';
import '../../inbox/controllers/inbox_controller.dart';
import '../../offer/controllers/offer_controller.dart';
import '../controllers/root_controller.dart';

class RootBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RootController>(
      () => RootController(),
    );

    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
    Get.lazyPut<OfferController>(
      () => OfferController(),
    );

    Get.lazyPut<InboxController>(
      () => InboxController(),
    );
  }
}
