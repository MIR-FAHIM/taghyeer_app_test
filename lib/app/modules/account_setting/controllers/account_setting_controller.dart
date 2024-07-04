import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:paystation/app/models/district_model.dart';
import 'package:paystation/app/models/division_model.dart';
import 'package:paystation/app/models/thana_model.dart';
import 'package:paystation/app/models/union_model.dart';
import 'package:paystation/app/models/user_model.dart';
import 'package:paystation/app/modules/account_setting/controllers/interface.dart';
import 'package:paystation/app/modules/account_setting/repo/account_setting_repository.dart';
import 'package:paystation/app/modules/account_setting/repo/interface.dart';
import 'package:paystation/app/repositories/location_repo/interface.dart';
import 'package:paystation/app/repositories/location_repo/location_repository.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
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
  final userData = UserModel().obs;
  var selectedImagePath = ''.obs;
  var selectedImageSize = ''.obs;
  final imagepath = ''.obs;
  var cropImagePath = ''.obs;
  var cropImageSize = ''.obs;
  final orgImageFile = File('').obs;
  // Compress code
  var compressImagePath = ''.obs;
  var compressImageSize = ''.obs;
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
  void getImage(ImageSource imageSource, String type) async {
    selectedImagePath = ''.obs;
    selectedImageSize = ''.obs;

    // Crop code
    cropImagePath = ''.obs;
    cropImageSize = ''.obs;

    // Compress code
    compressImagePath = ''.obs;
    compressImageSize = ''.obs;

    final pickedFile = await ImagePicker().getImage(source: imageSource);
    if (pickedFile != null) {
      selectedImagePath.value = pickedFile.path;
      selectedImageSize.value = ((File(selectedImagePath.value)).lengthSync() / 1024 / 1024).toStringAsFixed(2) + " Mb";

      // Crop
      final cropImageFile = await ImageCropper().cropImage(sourcePath: selectedImagePath.value, maxWidth: 512, maxHeight: 512, compressFormat: ImageCompressFormat.jpg);
      cropImagePath.value = cropImageFile!.path;
      cropImageSize.value = ((File(cropImagePath.value)).lengthSync() / 1024 / 1024).toStringAsFixed(2) + " Mb";

      // Compress
      print('compress path: ${cropImagePath.value}');
      final dir = Directory.systemTemp;
      final targetPath = dir.absolute.path + '/' + cropImagePath.value.split('/').last;
      var compressedFile = await FlutterImageCompress.compressAndGetFile(cropImagePath.value, targetPath, quality: 100, keepExif: false, autoCorrectionAngle: true, rotate: 0);
      compressImagePath.value = compressedFile!.path;
      compressImageSize.value = ((File(compressImagePath.value)).lengthSync() / 1024 / 1024).toStringAsFixed(2) + " Mb";

      // final bytes = compressedFile.readAsBytesSync();

      List<int> bytes = compressedFile.readAsBytesSync();

      if (type == 'org_image') {
        orgImageFile.value = File(compressedFile.path);
        // nidRead();

        userData.value.org_image = base64Encode(bytes);
        userData.update((val) {});
      }

      // if (type == 'user') {
      //   userData.value.image = base64Encode(bytes);
      //   userData.update((val) {});
      // }



      uploadImageController(userData.value.org_image);
    } else {
      Get.snackbar('Error', 'No image selected', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
  void getImage13(ImageSource imageSource, String type) async {
    selectedImagePath = ''.obs;
    selectedImageSize = ''.obs;

    // Crop code
    cropImagePath = ''.obs;
    cropImageSize = ''.obs;

    // Compress code
    compressImagePath = ''.obs;
    compressImageSize = ''.obs;

    FilePickerResult? pickedFile = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    if (pickedFile != null) {
      selectedImagePath.value = pickedFile.files.first.path.toString();
      selectedImageSize.value = ((File(selectedImagePath.value)).lengthSync() / 1024 / 1024).toStringAsFixed(2) + " Mb";

      // Crop
      final cropImageFile = await ImageCropper().cropImage(sourcePath: selectedImagePath.value, maxWidth: 512, maxHeight: 512, compressFormat: ImageCompressFormat.jpg);
      cropImagePath.value = cropImageFile!.path;
      cropImageSize.value = ((File(cropImagePath.value)).lengthSync() / 1024 / 1024).toStringAsFixed(2) + " Mb";

      // Compress
      print('compress path: ${cropImagePath.value}');
      final dir = Directory.systemTemp;
      final targetPath = dir.absolute.path + '/' + cropImagePath.value.split('/').last;
      var compressedFile = await FlutterImageCompress.compressAndGetFile(cropImagePath.value, targetPath, quality: 100, keepExif: false, autoCorrectionAngle: true, rotate: 0);
      compressImagePath.value = compressedFile!.path;
      compressImageSize.value = ((File(compressImagePath.value)).lengthSync() / 1024 / 1024).toStringAsFixed(2) + " Mb";

      // final bytes = compressedFile.readAsBytesSync();

      List<int> bytes = compressedFile.readAsBytesSync();

      if (type == 'org_image') {
        orgImageFile.value = File(compressedFile.path);
        // nidRead();

        userData.value.org_image = base64Encode(bytes);
        userData.update((val) {});
      }

      // if (type == 'user') {
      //   userData.value.image = base64Encode(bytes);
      //   userData.update((val) {});
      // }



      uploadImageController(userData.value.org_image);
    } else {
      Get.snackbar('Error', 'No image selected', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
  uploadImageController(image){
      AccountSettingRepository().uplaodImage(org_image: image).then((value) {
if(value["result"] == "success"){

  Get.showSnackbar(Ui.SuccessSnackBar(
      message: 'Organization Image Uploaded'.tr,
      title: 'Success'.tr));
  Get.toNamed(Routes.LOGIN);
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
