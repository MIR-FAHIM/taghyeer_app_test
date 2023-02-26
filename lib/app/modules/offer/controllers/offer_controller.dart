import 'package:get/get.dart';
import 'package:paystation/app/models/ad_banner_model.dart';
import 'package:paystation/app/modules/home/repo/home_repo.dart';
import 'package:paystation/app/modules/home/repo/interface.dart';

class OfferController extends GetxController {
  //TODO: Implement OfferController

  final HomeCheckRepositoryInterface _homeCheckRepositoryInterface = HomeRepository();

  final offerBanner = <AdBannerModel>[].obs;
  final offerBannerLoaded = false.obs;
  @override
  void onInit() {
    super.onInit();
    getAdBanner();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  getAdBanner() async {
    _homeCheckRepositoryInterface.getBanner().then((resp) {
      offerBanner.value = resp;
      offerBannerLoaded.value = true;
    });
  }
}
