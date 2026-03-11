import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taghyeer/app/modules/posts/view/post_view.dart';
import 'package:taghyeer/app/modules/products/view/products_view.dart';
import 'package:taghyeer/app/modules/settings/views/settings_view.dart';

import 'package:taghyeer/main.dart';

import 'package:new_version_plus/new_version_plus.dart';

import '../../../routes/app_pages.dart';



class RootController extends GetxController {
  //TODO: Implement RootController
  final currentIndex = 0.obs;
  final appDataLoaded = false.obs;
  @override
  void onInit() {
    super.onInit();


    advancedStatusCheck();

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
    ProductListView(),
    PostView(),
    SettingsView(),

  ];

  Widget get currentPage => pages[currentIndex.value];



  advancedStatusCheck() async {
    print("hle broooooo");
    final newVersion = NewVersionPlus(
      androidId: 'com.taghyeer.test',
    );
    var status = await newVersion.getVersionStatus();
    print("version status ${status!.appStoreLink}");
    if (status.canUpdate == true) {
      print("update av");
      newVersion.showUpdateDialog(
        // launchMode: LaunchMode.externalApplication,
        context: Get.context!,
        versionStatus: status,
        dialogTitle: 'Update Available!',
        dialogText: 'Upgrade  ${status.localVersion} to ${status.storeVersion}',
      );
    }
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
