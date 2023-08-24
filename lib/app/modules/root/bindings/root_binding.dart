import 'package:get/get.dart';
import 'package:paystation/app/modules/qr/controllers/qr_controller.dart';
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
    Get.lazyPut<QRController>(
          () => QRController(),
    );

    Get.lazyPut<InboxController>(
      () => InboxController(),
    );
  }
}
