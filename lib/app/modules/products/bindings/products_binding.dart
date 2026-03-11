import 'package:get/get.dart';
import 'package:taghyeer/app/modules/products/controller/products_controller.dart';





class ProductBinding extends Bindings {
  @override
  void dependencies() {

    Get.lazyPut<ProductController>(
          () => ProductController(),
    );

  }
}
