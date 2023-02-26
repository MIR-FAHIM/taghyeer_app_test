import 'package:get/get.dart';

import '../controllers/payment_collection_history_controller.dart';

class PaymentCollectionHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentCollectionHistoryController>(
      () => PaymentCollectionHistoryController(),
    );
  }
}
