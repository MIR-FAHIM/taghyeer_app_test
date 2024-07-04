import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/signup_service_fee_confirm/controllers/signup_service_fee_confirm_controller.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../controllers/signup_webview_controller.dart';

class SignupWebviewView extends GetView<SignupWebviewController> {
  final GlobalKey webViewKey = GlobalKey();

  // InAppWebViewController? webViewController;
  // InAppWebViewGroupOptions options = InAppWebViewGroupOptions(
  //     crossPlatform: InAppWebViewOptions(
  //       useShouldOverrideUrlLoading: true,
  //       mediaPlaybackRequiresUserGesture: false,
  //     ),
  //     android: AndroidInAppWebViewOptions(
  //       useHybridComposition: true,
  //     ),
  //     ios: IOSInAppWebViewOptions(
  //       allowsInlineMediaPlayback: true,
  //     ));

  String url = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Get.theme.splashColor,
        resizeToAvoidBottomInset: true,
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: Text("Registration Payment".tr),
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () {
                Get.back();
                // Get.put(SignupServiceFeeConfirmController()).getRegPaymentUrl();
              },
            ),
          ),
        ),
        body: Obx(() {
          return Stack(
            children: <Widget>[
              WebView(
                initialUrl: controller.paymentUrl.value.replaceAll('https', 'http'),
                javascriptMode: JavascriptMode.unrestricted,
                onWebViewCreated: (WebViewController webViewController) {
                  controller.webcontroller.complete(webViewController);
                },
                onPageStarted: (String string) async {
                  print('SignupWebviewView.build current url: $string');
                  if (string.contains('status=Successful')) {
                    Get.put(SignupServiceFeeConfirmController()).getRegPaymentUrl();
                  }
                },
                onPageFinished: (finish) {
                  print(finish);

                  controller.isLoaded.value = true;
                },
                onWebResourceError: (error) {
                  print(error.description);
                },
              ),
              controller.isLoaded.isFalse ? Center(child: Ui.customLoader()) : Wrap(),
            ],
          );
        })

        // InAppWebView(
        //   key: webViewKey,
        //   initialUrlRequest: URLRequest(url: Uri.parse(controller.paymentUrl.value)),
        //   initialOptions: InAppWebViewGroupOptions(android: AndroidInAppWebViewOptions(mixedContentMode: AndroidMixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW)),
        //   onWebViewCreated: (controller) {
        //     webViewController = controller;
        //   },
        //   androidOnPermissionRequest: (controller, origin, resources) async {
        //     return PermissionRequestResponse(resources: resources, action: PermissionRequestResponseAction.GRANT);
        //   },
        //   //   onProgressChanged: (wcontroller, progress) {
        //   //     if (progress == 100) {}
        //   //     controller.progress.value = 1.0;
        //   //   },
        //   //   onConsoleMessage: (controller, consoleMessage) {
        //   //     print(consoleMessage);
        //   //   },
        //   // ),
        //   // controller.progress.value < 1.0
        //   //     ? Center(
        //   //         child: Container(
        //   //           height: 100,
        //   //           width: 100,
        //   //           child: CircularProgressIndicator(),
        //   //         ),
        //   //       )
        //   //     : Container(),
        // ),

        // InAppWebView(
        //   initialUrlRequest: URLRequest(url: Uri.parse(controller.paymentUrl.value)),
        //   initialOptions: InAppWebViewGroupOptions(android: AndroidInAppWebViewOptions(mixedContentMode: AndroidMixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW)),
        // ),
        );
  }
}
