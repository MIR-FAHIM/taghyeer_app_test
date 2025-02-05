import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/operator_model.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/modules/qr/controllers/qr_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';

class BanglaQRView extends GetView<QRController> {
  const BanglaQRView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WillPopScope(
        onWillPop: () {
          Get.offAllNamed(Routes.ROOT);
          return Future.value(false);
        },
        child: SafeArea(
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Stack(
              children: [
                // Main Content Column
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo Row


                    // QR Code with Frame
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),

                      ),
                      child: ClipOval(
                        child: Image.asset(
                          "assets/icons/ky.png",
                          fit: BoxFit.contain,
                          height: Get.height * 0.1,
                          width: Get.width * 0.4,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // Image Frame (Placeholder or QR Image)
                    Container(
                      width: Get.width * 0.7,
                      height: Get.height * 0.3,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/icons/Frame.png"),
                          fit: BoxFit.contain,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.blue,  // Set the border color to blue
                          width: 3,            // Set the border width
                        ),
                      ),
                    ),

                    BlockButtonWidget(
                      onPressed: () {

                      },
                      color: Colors.white,
                      text: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Scan And Pay with".tr,
                            style: Get.textTheme.bodyMedium!
                                .merge(TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                          ),
                          Image.asset("assets/images/banglaqr.png",height: 40,width: 40,),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    // Payment Options (Cards/Icons)
                    Card(
                      margin: EdgeInsets.symmetric(horizontal: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 5,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildPaymentIcon("assets/icons/mscard.png"),
                              _buildPaymentIcon("assets/icons/visa.png"),
                              _buildPaymentIcon("assets/icons/nexus.png"),
                              _buildPaymentIcon("assets/icons/rck.png"),
                              _buildPaymentIcon("assets/icons/bkash.png"),
                              _buildPaymentIcon("assets/icons/nagad.png"),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildPaymentIcon("assets/icons/upay.png"),
                              _buildPaymentIcon("assets/icons/is.png"),
                              _buildPaymentIcon("assets/icons/isw.png"),
                              _buildPaymentIcon("assets/icons/ok.png"),
                              _buildPaymentIcon("assets/icons/un.png"),
                              _buildPaymentIcon("assets/icons/tap.png"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Progress Indicator
                controller.progress.value < 1
                    ? Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(
                    value: controller.progress.value,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                )
                    : SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper function for Payment Icons
  Widget _buildPaymentIcon(String assetPath) {
    return Image.asset(
      assetPath,
      height: Get.height * 0.05,
      width: Get.width * 0.07,
    );
  }
}
