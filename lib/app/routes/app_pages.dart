import 'package:get/get.dart';

import 'package:taghyeer/app/modules/auth/login/bindings/login_binding.dart';

import 'package:taghyeer/app/modules/auth/login/views/login_view.dart';
import 'package:taghyeer/app/modules/posts/binding/posts_binding.dart';
import 'package:taghyeer/app/modules/posts/view/post_detail.dart';
import 'package:taghyeer/app/modules/products/bindings/products_binding.dart';
import 'package:taghyeer/app/modules/products/view/product_detail.dart';

import '../modules/root/bindings/root_binding.dart';
import '../modules/root/views/root_view.dart';

import '../modules/splashscreen/bindings/splashscreen_binding.dart';
import '../modules/splashscreen/views/splashscreen_view.dart';

import '../modules/welcome/bindings/welcome_binding.dart';
import '../modules/welcome/views/welcome_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASHSCREEN;
  // static const INITIAL = Routes.Transaction_Successful;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.ROOT,
      page: () => RootView(),
      binding: RootBinding(),
    ),
    GetPage(
      name: _Paths.SPLASHSCREEN,
      page: () => SplashscreenView(),
      binding: SplashscreenBinding(),
    ),
    GetPage(
      name: _Paths.WELCOME,
      page: () => WelcomeView(),
      binding: WelcomeBinding(),
    ),

    GetPage(
      name: _Paths.PRODUCT_DETAILS,
      page: () => ProductDetailPage(),
      binding: ProductBinding(),
    ),GetPage(
      name: _Paths.POST_DETAIL,
      page: () => PostDetailPage(),
      binding: PostsBinding(),
    ),
  ];
}
