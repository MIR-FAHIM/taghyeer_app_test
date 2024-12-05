import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:paystation/app/modules/qr/view/qr_screen.dart';
import 'package:paystation/app/modules/qr/view/qr_tab_screen.dart';
import 'package:paystation/app/modules/root/repo/appinfor_repo.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';
import 'package:paystation/main.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:new_version_plus/new_version_plus.dart';
import '../../../../service/sharedpref_service.dart';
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
    advancedStatusCheck();
    loginDuration().then((e) {
      int day = DateTime.parse(DateTime.now().toString())
          .difference(DateTime.parse(e))
          .inDays;
      print("my day duration is ++++++++ $day");
      if (day > 15) {
        String phone =
            Get.find<AuthService>().currentUser.value.mobileNumber ?? '';
        Get.find<AuthService>().removeCurrentUser();

        SharedPreff.to.prefss.remove("logindate");
        Get.offAllNamed(
          Routes.SPLASHSCREEN,
        );
      }
    });
    // getAppInformation();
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
    QrTabPage(),
    InboxView(),
  ];

  Widget get currentPage => pages[currentIndex.value];

  getAppInformation() async {
    print("merchant id is ${Get.find<AuthService>().currentUser.value.id}");
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    AppInfoRepository().getAppinfo(packageInfo.version).then((response) async {
      if (response[0]['update_required'].toString() == '1') {
        Ui.showAwesomeDialog(
            'INFO',
            'A new version is available.\nPlease update your app.',
            Colors.yellow.shade500,
            isBarrierDismiss: false, () async {
          if (!await launchUrl(
            Uri.parse(
                'https://play.google.com/store/apps/details?id=com.paystation.bd'),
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

  advancedStatusCheck() async {
    print("hle broooooo");

    final newVersion = NewVersionPlus(
      //iOSId: 'com.google.Vespa',
      androidId: 'com.payplus.merchant',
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

  loginDuration() async {
    String? date = await SharedPreff.to.prefss.getString("logindate");
    return date;
    //  print("login duration bro");
    // int day = DateTime.parse(DateTime.now().toString()).difference(DateTime.parse(date!)).inDays ;
    // print("my login duration $day");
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
