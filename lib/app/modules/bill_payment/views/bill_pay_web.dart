import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/bill_payment/controllers/bill_payment_controller.dart';
import 'package:paystation/app/modules/webview/controllers/webview_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class BillPayWebviewView extends GetView<WebviewController> {
  final GlobalKey webViewKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    Map data = Get.arguments["data"];

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Get.theme.splashColor,
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.primaryColor,
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Text(controller.title.value.tr),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () => Get.offAllNamed(Routes.ROOT),
          ),
        ),
      ),
      body: WillPopScope(
        onWillPop: () {
          Get.offAllNamed(Routes.ROOT);
          return Future.value(false);
        },
        child: Obx(() {
          return Stack(
            children: <Widget>[
              InAppWebView(
                key: webViewKey,
                initialUrlRequest:
                URLRequest(url: Uri.parse(controller.paymentUrl.value)),
                initialOptions: InAppWebViewGroupOptions(
                  crossPlatform: InAppWebViewOptions(
                    useShouldOverrideUrlLoading: true,
                    javaScriptEnabled: true,
                  ),
                  android: AndroidInAppWebViewOptions(
                    useHybridComposition: true,
                    mixedContentMode:
                    AndroidMixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW,
                  ),
                  ios: IOSInAppWebViewOptions(
                    allowsInlineMediaPlayback: true,
                  ),
                ),
                onWebViewCreated: (InAppWebViewController webViewController) {
                  controller.webcontroller.complete(webViewController);
                },
                onLoadStart: (controller, url) async {
                  //status=Successful
                  print("Page started loading for bill payment +++++++: $url");
                  print("bill_refer_id is: ${data["bill_payment_id"]}");
                  print("bill_payment_id is: ${data["bill_payment_id"]}");
                  print("bill payment is: ${data["bill_amount"]}");

                  if (url != null && url.toString().contains("status=Successful")) {
                    Get.find<BillPaymentController>().billPaymentController(
                      billPaymentID: data["bill_payment_id"],
                      billRefId: data["bill_refer_id"],
                      billAmount: data["bill_amount"],
                      serviceCharge: data["service_charge"],
                      onlineCharge: data["charge_for_online_balance_received"],
                      totalAmount: data["grand_total_amount"],
                    );
                  }
                },
                onLoadStop: (controller, url) async {
                  print("Page finished loading: $url");
                  this.controller.isLoaded.value = true;
                },
                onLoadError: (controller, url, code, message) {
                  print("Error loading page: $message");
                },
                onConsoleMessage: (controller, consoleMessage) {
                  print("Console Message: ${consoleMessage.message}");
                },
              ),
              controller.isLoaded.isFalse
                  ? Center(child: Ui.customLoader())
                  : Wrap(),
            ],
          );
        }),
      ),
    );
  }
}
