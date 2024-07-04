import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/operator_model.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/modules/qr/controllers/qr_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/helper.dart';
import 'package:paystation/common/ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../bill_payment/widgets/billpay_card_widget.dart';

class QRView extends GetView<QRController> {
  const QRView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        endDrawer: MainDrawerWidget(),
        appBar: PreferredSize(
          preferredSize: const Size(65, 65),
          child: AppBar(
            backgroundColor:  AppColors.themeAppColor,
            centerTitle: true,
            title: Text('QR Code'.tr),
            automaticallyImplyLeading: false,
            elevation: 0,
            actions: [
              IconButton(
                  onPressed: () {
                    Get.toNamed(Routes.Notification_View);
                  },
                  icon: const Icon(
                    CupertinoIcons.bell,
                    color: Colors.white70,
                  )),
              IconButton(
                  onPressed: () => {Scaffold.of(context).openEndDrawer()},
                  icon: const Icon(
                    Icons.menu,
                    color: Colors.white70,
                  )),
            ],
          ),
        ),
        body: WillPopScope(
          onWillPop: () {
            Get.offAllNamed(Routes.ROOT);

            return Future.value(false);
          },
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Stack(
              children: [
                InAppWebView(
                  initialOptions: InAppWebViewGroupOptions(
                      crossPlatform: InAppWebViewOptions(
                    useOnDownloadStart: true,
                    transparentBackground: true,
                  )),
                  //
                  initialUrlRequest: URLRequest(
                    // url: Uri.parse("https://shl.com.bd/ticket/bus/agent/ticket-details/639"),
                    url: Uri.parse(
                        "https://shl.com.bd/customer/qrcode/${Get.find<AuthService>().currentUser.value.customerCode}"),
                    headers: {
                      "msisdn": Get.find<AuthService>()
                          .currentUser
                          .value
                          .mobileNumber!,
                      "token": Get.find<AuthService>().currentUser.value.token!
                    },
                  ),
                  onLoadStart: (InAppWebViewController controller, url) {
                    print("i am here 11");
                    print("onLoadStart++++++++++++++++++++++++++ " +
                        url.toString());
                    if (url.toString().contains("ticket-details/")) {}
                  },
                  onDownloadStartRequest: (webController, url) async {
                    // downloadFile(url.url.toString());
                    print("download url is ${url.url}");
                    controller.launchUrlController(url.url.toString());
                  },
                  onWebViewCreated: (InAppWebViewController inAppController) {
                    controller.inAppWebViewController = inAppController;
                  },
                  onProgressChanged:
                      (InAppWebViewController webController, int progress) {
                    controller.progress.value = progress / 100;
                  },
                ),
                controller.progress.value < 1
                    ? Container(
                        child: LinearProgressIndicator(
                          value: controller.progress.value,
                        ),
                      )
                    : SizedBox()
              ],
            ),
          ),
        ));
  }
}
