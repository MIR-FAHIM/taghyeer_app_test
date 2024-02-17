import 'package:get/get.dart';
import 'package:paystation/app/models/ad_banner_model.dart';
import 'package:paystation/app/models/dashboardReportModel.dart';
import 'package:paystation/app/modules/home/controllers/interface.dart';
import 'package:paystation/app/modules/home/repo/home_repo.dart';
import 'package:paystation/app/modules/home/repo/interface.dart';
import 'package:paystation/app/modules/settings/controllers/language_controller.dart';

class HomeController extends GetxController implements HomeControllerInterface {
  //TODO: Implement HomeController
  final HomeCheckRepositoryInterface _homeCheckRepositoryInterface = HomeRepository();

  final balance = '0.0'.obs;
  final status = false.obs;

  final AdBanner = <AdBannerModel>[].obs;
  final AdBannerLoad = false.obs;

  // PickedFile? imageFile = null.obs as PickedFile?;

  // void _openCamera() async {
  //   final pickedFile = await ImagePicker().getImage(
  //     source: ImageSource.camera,
  //   );
  //   // Ui.customLoaderDialog();

  //   imageFile = pickedFile!;

  //   // Navigator.pop(context);
  // }

  // final isAnimation = false.obs;
  // final isBalanceShown = false.obs;
  // final isBalance = true.obs;

  final dashboardReport = DahsboardReportModel().obs;
  @override
  Future<void> onInit() async {
    getLanguageSwitch();
    getBalance();
    getAdBanner();
    getDashBoardReport();
    super.onInit();
  }

  Future refreshHome() async {
    getBalance();
    getAdBanner();
    getDashBoardReport();
  }

  @override
  getLanguageSwitch() {
    if (Get.find<LanguageController>().locale.value == 'en_US') {
      status.value = true;
    } else {
      status.value = false;
    }
  }

  @override
  getDashBoardReport() async {
    //Ui.customLoaderDialog();
    _homeCheckRepositoryInterface.dashboardData().then((resp) {
      // Get.back();
      dashboardReport.value = resp;
    });
  }

  @override
  getDashBoardWithoutLoadReport() async {
    _homeCheckRepositoryInterface.dashboardData().then((resp) {
      dashboardReport.value = resp;
    });
  }

  @override
  getBalance() async {
    print("also calling from ps  button");
    _homeCheckRepositoryInterface.balanceCheck().then((resp) {
      balance.value = resp['balance'].toStringAsFixed(2);
      print("sahed");
      print(resp);
    });
  }

  @override
  getAdBanner() async {
    _homeCheckRepositoryInterface.getBanner().then((resp) {
      AdBanner.value = resp;
      AdBannerLoad.value = true;
    });
  }

  // void changeState() async {
  //   // getBalance();

  //   isAnimation.value = true;
  //   isBalance.value = false;

  //   await Future.delayed(
  //       Duration(milliseconds: 800), () => isBalanceShown.value = true);
  //   await Future.delayed(
  //       Duration(seconds: 3), () => isBalanceShown.value = false);
  //   await Future.delayed(
  //       Duration(milliseconds: 200), () => isAnimation.value = false);
  //   await Future.delayed(
  //       Duration(milliseconds: 800), () => isBalance.value = true);
  // }
}
