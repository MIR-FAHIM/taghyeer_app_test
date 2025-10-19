import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:share_plus/share_plus.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:paystation/app/models/ad_banner_model.dart';
import 'package:paystation/app/modules/home/repo/home_repo.dart';
import 'package:paystation/app/modules/home/repo/interface.dart';
import 'package:paystation/app/modules/payment_collection/repo/payment_collection.dart';
import 'package:paystation/app/modules/qr/view/bangla_qr.dart';
import 'package:paystation/app/modules/qr/view/qr_screen.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:url_launcher/url_launcher.dart';


class QRController extends GetxController {
  final HomeCheckRepositoryInterface _homeCheckRepositoryInterface = HomeRepository();
  // WebView controller
  late InAppWebViewController inAppWebViewController;
  // State observables
  final offerBanner = <AdBannerModel>[].obs;
  final offerBannerLoaded = false.obs;
  final progress = 0.0.obs;

  // QR code data
  final qrData = ''.obs;
  final genrateBanglaQrData = ''.obs;
  final qrUrlBangla = ''.obs;
  final isBanglaQR = false.obs;

  final qrPages = [
    QRView(),
    BanglaQRView(),
  ].obs;

  // QR image key
  final  globalKey = GlobalKey().obs;

  @override
  void onInit() {
    createBanglaQR();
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

  // Open external URLs
  Future<void> launchUrlController(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> share(qr) async {
    final outletName = Get.find<AuthService>().currentUser.value.outletName;
    final message = 'General QR Generated from $outletName\n$qr';
   await SharePlus.instance.share(
        ShareParams(
          title:
          'General QR Generated from ${Get.find<AuthService>().currentUser.value.outletName}',
          text:
          message,

          subject:
          'General QR Generated from ${Get.find<AuthService>().currentUser.value.outletName}',
        )
    );

  }

  Future<void> shareBnQr(qr) async {
    final outletName = Get.find<AuthService>().currentUser.value.outletName;
    final message = 'Bangla QR Generated from $outletName\n$qr';
   await SharePlus.instance.share(
        ShareParams(
          title:
          'Bangla QR Generated from ${Get.find<AuthService>().currentUser.value.outletName}',
          text:
          message,

          subject:
          'Bangla QR Generated from ${Get.find<AuthService>().currentUser.value.outletName}',
        )
    );

  }
  shareBanglaQR(String qr){
    shareBnQr(qr);
  }
  shareGeneralQR(String qr){
    share(qr);
  }
  Future<void> saveAndShareQr(BuildContext context) async {
    print('here111');
    try {
      // Make sure the boundary is ready
      RenderRepaintBoundary? boundary = globalKey.value.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      print('here111++++');
      if (boundary == null) {
        throw Exception('QR code not rendered yet');
      }
      print('here  222222');
      // Capture image
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) throw Exception('Failed to get QR code bytes');

      Uint8List pngBytes = byteData.buffer.asUint8List();

      // Save the image to temp directory
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/qr_code.png';
      final file = File(filePath);
      await file.writeAsBytes(pngBytes);
      print('Image captured. Byte length: ${pngBytes.length}');
      // Share
      await Share.shareXFiles([XFile(filePath)], text: 'Here is the QR Code for your project.');

    } catch (e) {
      print('Error saving/sharing QR: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to share QR Code: $e')),
      );
    }
  }

  createBanglaQR() async {

      PaymentCollectionRepository()
          .createBanglaQR()
          .then((resp) {

        if (resp['result'] == true) {
          isBanglaQR.value = true;
          genrateBanglaQrData.value = resp['qrData'][0]['QRString'];
          qrData.value =resp['qrData'][0]['QRString'].replaceAll(' ', '%20');
          qrUrlBangla.value ="${resp['qr_url']}${qrData.value}";
          print("my qr data is ${qrData.value}");

        } else {
          isBanglaQR.value = false;
          // Get.showSnackbar(
          //     Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
        }
      });
    }
  }
  // Save and share QR image




