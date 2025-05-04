import 'package:get/get.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';



class DueDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DueDashboardController>(
          () => DueDashboardController(),
    );
  }
}
