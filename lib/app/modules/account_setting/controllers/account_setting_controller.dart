import 'package:get/get.dart';
import 'package:paystation/app/models/district_model.dart';
import 'package:paystation/app/models/division_model.dart';
import 'package:paystation/app/models/thana_model.dart';
import 'package:paystation/app/models/union_model.dart';
import 'package:paystation/app/modules/account_setting/controllers/interface.dart';
import 'package:paystation/app/modules/account_setting/repo/account_setting_repository.dart';
import 'package:paystation/app/modules/account_setting/repo/interface.dart';
import 'package:paystation/app/repositories/location_repo/interface.dart';
import 'package:paystation/app/repositories/location_repo/location_repository.dart';
import 'package:paystation/common/ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountSettingController extends GetxController implements AccountSettingControllerInterface  {
  //TODO: Implement AccountSettingController


  final LocationRepositoryInterface _locationRepositoryInterface=LocationRepository();
final AccountSettingRepositoryInterface _settingRepositoryInterface=AccountSettingRepository();
  final name = ''.obs;
  final id = ''.obs;
  final email = ''.obs;
  final phone = ''.obs;

  final imagepath = ''.obs;

  final divisionId = ''.obs;
  final districtId = ''.obs;
  final thanaId = ''.obs;
  final unionId = ''.obs;
  final wordNo = ''.obs;

  final permanentAddress = ''.obs;
  final presentAddress = ''.obs;

  final divisions = <DivisionModel>[].obs;
  final divisionLoaded = false.obs;

  final districts = <DistrictModel>[].obs;

  final thanas = <ThanaModel>[].obs;

  final unions = <UnionModel>[].obs;

  @override
  Future<void> onInit() async {
    //await getAccountData();
    await getDivisions();
    LoadImage();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  getDivisions() async {
    _locationRepositoryInterface.getDivisions().then((resp) {
      divisions.value = resp;
      divisionLoaded.value = true;
    });
  }

  @override
  getDistrict() async {
    Ui.customLoaderDialog();
    _locationRepositoryInterface.getDistrict(divisionId.value).then((resp) {
      Get.back();
      districts.value = resp;
    });
  }

  @override
  getThana() async {
    Ui.customLoaderDialog();
    _locationRepositoryInterface.getThana(districtId.value).then((resp) {
      Get.back();
      thanas.value = resp;
    });
  }

  @override
  getUnion() async {
    Ui.customLoaderDialog();
    _locationRepositoryInterface.getUnion(thanaId.value).then((resp) {
      Get.back();
      unions.value = resp;
    });
  }

  @override
  Future<void> LoadImage() async {
    SharedPreferences saveimage = await SharedPreferences.getInstance();
    imagepath.value = saveimage.getString("imagepath") ?? '';
  }

  @override
  saveInfoo() async {
    Ui.customLoaderDialog();
    _settingRepositoryInterface
        .saveAccountInfo(
      name.value,
      id.value,
      email.value,
      phone.value,
      divisionId.value,
      districtId.value,
      thanaId.value,
      unionId.value,
      wordNo.value,
      permanentAddress.value,
      presentAddress.value,
    )
        .then((resp) {
      Get.back();
      if (resp['result'] == 'success') {
        Get.showSnackbar(Ui.SuccessSnackBar(message: 'Information Saved Successfully'.tr, title: 'Success'.tr));
      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(message: "Information Couldn't Saved".tr, title: 'Error'.tr));
      }
    });
  }

  @override
  getAccountData() async {
    divisionLoaded.value = false;
    _settingRepositoryInterface.accountInfo().then((resp) {
      print(resp);
      divisionLoaded.value = true;
    });
  }
}
