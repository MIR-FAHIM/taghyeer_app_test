import 'dart:async';
import 'dart:io';

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewController extends GetxController {
  //TODO: Implement WebviewController
  Completer<InAppWebViewController> webcontroller = Completer<InAppWebViewController>();

  final paymentUrl = ''.obs;
  final trxId = ''.obs;
  final title = ''.obs;
  final progress = 0.0.obs;

  final isLoaded = false.obs;

  @override
  void onInit() {
    paymentUrl.value = Get.arguments['paymentURL'];
    title.value = Get.arguments['title'];



    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }
}
