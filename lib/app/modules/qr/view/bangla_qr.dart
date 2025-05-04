import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/models/operator_model.dart';
import 'package:paystation/app/modules/account_setting/controllers/account_setting_controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:paystation/app/modules/qr/controllers/qr_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';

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
          child: Obx(
             () {
              return Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: Stack(
                  children: [
                    // Main Content Column
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Logo Row

                        // QR Code with Frame
                        Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle, // Make the container circular
                          ),
                          child: CircleAvatar(
                            radius: Get.height * 0.05, // Adjust size
                            backgroundColor:
                                Colors.grey[200], // Placeholder background
                            backgroundImage: CachedNetworkImageProvider(
                              "https://shl.com.bd/uploads/userimages/${Get.find<AccountSettingController>().profileDataFromAPi.value.orgImage}",
                            ),
                            onBackgroundImageError: (_, __) {}, // Prevent errors
                          ),
                        ),
                        SizedBox(height: 20),

                        // Image Frame (Placeholder or QR Image)
                        Center(
                          child: Container(
                            width: Get.width * 0.7,
                            height: Get.height * 0.3,
                            child: controller.isBanglaQR.value == true
                                ? Center(
                                  child: RepaintBoundary(
                                      key: controller.globalKey.value,
                                      child: QrImageView(
                                        data: controller.genrateBanglaQrData.value,
                                        version: QrVersions.auto,
                                        size: 250.0,
                                        gapless: false,
                                      ),
                                    ),
                                )
                                : Center(
                                    child: Text("No Bangla QR created for you yet.")),
                          ),
                        ),

                        BlockButtonWidget(
                          onPressed: () {
                            print("bangla qr url is ${controller.qrUrlBangla.value}");
                            controller.shareBanglaQR(controller.qrUrlBangla.value);
                          },
                          color: Colors.white,
                          text: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              controller.isBanglaQR.value == true
                                  ? Text(
                                      "Share Bangla QR".tr,
                                      style: Get.textTheme.bodyMedium!.merge(
                                          TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold)),
                                    )
                                  : Text(
                                      "Please Contact with admin for Bangla QR Setting."
                                          .tr,
                                      style: Get.textTheme.bodySmall!.merge(
                                          TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold)),
                                    ),
                              Image.asset(
                                "assets/images/banglaqr.png",
                                height: 40,
                                width: 40,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),

                        // Payment Options (Cards/Icons)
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
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.blue),
                            ),
                          )
                        : SizedBox(),
                  ],
                ),
              );
            }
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
