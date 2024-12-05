import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/ad_banner_model.dart';
import 'package:paystation/app/modules/home/repo/home_repo.dart';
import 'package:paystation/app/modules/home/repo/interface.dart';
import 'package:paystation/app/modules/qr/view/bangla_qr.dart';
import 'package:paystation/app/modules/qr/view/qr_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class QRController extends GetxController {
  final HomeCheckRepositoryInterface _homeCheckRepositoryInterface =
      HomeRepository();
  late InAppWebViewController inAppWebViewController;
  final offerBanner = <AdBannerModel>[].obs;
  final offerBannerLoaded = false.obs;
  final progress = 0.0.obs;
  final qrPages = [
    QRView(),
    BanglaQRView(),
  ].obs;
  @override
  void onInit() {
    super.onInit();
    // getAdBanner();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> launchUrlController(url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  getAdBanner() async {
    _homeCheckRepositoryInterface.getBanner().then((resp) {
      offerBanner.value = resp;
      offerBannerLoaded.value = true;
    });
  }
}
