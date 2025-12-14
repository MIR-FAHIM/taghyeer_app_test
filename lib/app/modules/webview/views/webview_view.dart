import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';
import '../controllers/webview_controller.dart';

class WebviewView extends GetView<WebviewController> {
  final GlobalKey webViewKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Get.theme.splashColor,
      appBar: PreferredSize(
        preferredSize: const Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Text(controller.title.value.tr),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {

              if(Get.arguments['title'] == 'Teletalk Recharge'){
                Get.offAllNamed(Routes.CHECK_PHONE_NUMBER);

              }else{
                Get.offAllNamed(Routes.ROOT);

              }

            },
          ),
        ),
      ),
      body: WillPopScope(
        onWillPop: () {
          if(Get.arguments['title'] == 'Teletalk Recharge'){
            Get.offAllNamed(Routes.CHECK_PHONE_NUMBER);
            return Future.value(false);
          }else{
            Get.offAllNamed(Routes.ROOT);
            return Future.value(false);
          }

        },
        child: Obx(() {
          return Stack(
            children: <Widget>[
              InAppWebView(
                key: webViewKey,
                initialUrlRequest: URLRequest(url: WebUri(controller.paymentUrl.value)),
                initialOptions: InAppWebViewGroupOptions(
                  crossPlatform: InAppWebViewOptions(
                    useShouldOverrideUrlLoading: true,
                    javaScriptEnabled: true,
                  ),
                  android: AndroidInAppWebViewOptions(
                    useHybridComposition: true,
                    mixedContentMode: AndroidMixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW,
                  ),
                  ios: IOSInAppWebViewOptions(
                    allowsInlineMediaPlayback: true,
                  ),
                ),
                onWebViewCreated: (InAppWebViewController webViewController) {
                  controller.webcontroller.complete(webViewController);
                },
                shouldOverrideUrlLoading: (controller, navigationAction) async {
                  var url = navigationAction.request.url.toString();
                  if (url.contains("terms-conditions.php")) {
                    showDialog(
                      context: Get.context!,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          contentPadding: EdgeInsets.zero,
                          content: SizedBox(
                            width: Get.width * 0.9,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30),
                              ),
                              child: InAppWebView(
                                initialUrlRequest: URLRequest(url: WebUri(url)),
                                initialOptions: InAppWebViewGroupOptions(
                                  crossPlatform: InAppWebViewOptions(javaScriptEnabled: true),
                                ),
                                onWebViewCreated: (InAppWebViewController webViewController) {
                                  // Handle inner dialog WebView controller if needed
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    );
                    return NavigationActionPolicy.CANCEL;
                  }
                  return NavigationActionPolicy.ALLOW;
                },
                onLoadStart: (controller, url) {
                  print("Page started loading: $url");
                },
                onLoadStop: (controller, url) {
                  print("Page finished loading: $url");
                 // controller.isLoaded.value = true;
                },
                onLoadError: (controller, url, code, message) {
                  print("Error loading page: $message");
                },
              ),

            ],
          );
        }),
      ),
    );
  }
}
