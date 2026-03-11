import 'package:get/get.dart';
import 'package:taghyeer/app/modules/posts/controller/posts_controller.dart';
import 'package:taghyeer/app/modules/products/controller/products_controller.dart';
import 'package:taghyeer/app/modules/settings/bindings/settings_binding.dart';
import 'package:taghyeer/app/modules/settings/controllers/settings_controller.dart';



import '../controllers/root_controller.dart';

class RootBinding extends Bindings {
  @override
  void dependencies() {


    Get.lazyPut<RootController>(
      () => RootController(),
    );

 Get.lazyPut<ProductController>(
      () => ProductController(),
    );
Get.lazyPut<PostsController>(
      () => PostsController(),
    );
Get.lazyPut<SettingsController>(
      () => SettingsController(),
    );





  }
}
