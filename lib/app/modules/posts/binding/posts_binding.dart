import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:taghyeer/app/modules/posts/controller/posts_controller.dart';
import 'package:taghyeer/app/modules/products/controller/products_controller.dart';

class PostsBinding extends Bindings {
  @override
  void dependencies() {

    Get.lazyPut<PostsController>(
          () => PostsController(),
    );

  }
}
