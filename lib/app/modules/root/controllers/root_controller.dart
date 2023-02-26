import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:paystation/app/modules/root/repo/appinfor_repo.dart';
import 'package:paystation/common/ui.dart';
import 'package:paystation/main.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../routes/app_pages.dart';
import '../../home/views/home_view.dart';
import '../../inbox/views/inbox_view.dart';
import '../../offer/views/offer_view.dart';

class RootController extends GetxController {
  //TODO: Implement RootController
  final currentIndex = 0.obs;
  final appDataLoaded = false.obs;
  @override
  void onInit() {
    super.onInit();
    getAppInformation();
  }

  @override
  void onReady() {
    super.onReady();
    switch (type) {
      case '1':
        currentIndex.value = 1;
        // Get.toNamed(Routes.OFFER, arguments: type);
        break;
      case '2':
        Get.toNamed(Routes.RECHARGE_REPORT, arguments: type);
        break;
      case '3':
        Get.toNamed(Routes.TRANSACTION_HISTORY, arguments: type);
        break;

      case '4':
        Get.toNamed(Routes.PAYMENT_COLLECTION_HISTORY, arguments: type);
        break;
    }
  }

  @override
  void onClose() {}

  List<Widget> pages = [
    HomeView(),
    OfferView(),
    InboxView(),
  ];

  Widget get currentPage => pages[currentIndex.value];

  getAppInformation() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    AppInfoRepository().getAppinfo(packageInfo.version).then((response) async {
      if (response[0]['update_required'].toString() == '1') {
        Ui.showAwesomeDialog('INFO', 'A new version is available.\nPlease update your app.', Colors.yellow.shade500, isBarrierDismiss: false, () async {
          if (!await launchUrl(
            Uri.parse('https://play.google.com/store/apps/details?id=com.paystation.bd'),
            mode: LaunchMode.externalNonBrowserApplication,
          )) {
            throw 'Could not launch ${Uri.parse('https://play.google.com/store/apps/details?id=com.paystation.bd')}';
          }
        });
      }
    }).catchError((onError) {
      print('error: $onError');
      //var response = json.decode(onError.toString());
      //ScaffoldMessenger.of(Get.context!).showSnackBar(Ui.errorAwesomeSnackBar(message: response['message'], title: 'Error'));

      throw (onError);
    });
  }

  Future<void> changePageOutRoot(int _index) async {
    currentIndex.value = _index;
    await Get.offNamedUntil(Routes.ROOT, (Route route) {
      if (route.settings.name == Routes.ROOT) {
        return true;
      }
      return false;
    }, arguments: _index);
  }

  void changePage(int page) {
    currentIndex.value = page;
  }
}
