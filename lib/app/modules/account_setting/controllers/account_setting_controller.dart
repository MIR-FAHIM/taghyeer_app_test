import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/models/district_model.dart';
import 'package:paystation/app/models/division_model.dart';
import 'package:paystation/app/models/hotline_model.dart';
import 'package:paystation/app/models/profile_model.dart';
import 'package:paystation/app/models/thana_model.dart';
import 'package:paystation/app/models/union_model.dart';
import 'package:paystation/app/models/user_model.dart';
import 'package:paystation/app/modules/account_setting/controllers/interface.dart';
import 'package:paystation/app/modules/account_setting/repo/account_setting_repository.dart';
import 'package:paystation/app/modules/account_setting/repo/interface.dart';
import 'package:paystation/app/modules/hotline/repo/hotline_repo.dart';
import 'package:paystation/app/repositories/location_repo/interface.dart';
import 'package:paystation/app/repositories/location_repo/location_repository.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountSettingController extends GetxController
    implements AccountSettingControllerInterface {
  //TODO: Implement AccountSettingController

  final LocationRepositoryInterface _locationRepositoryInterface =
      LocationRepository();
  final AccountSettingRepositoryInterface _settingRepositoryInterface =
      AccountSettingRepository();
  final name = ''.obs;
  final id = ''.obs;
  final hotline = HotLineModel().obs;
  final kycStatus = 0.obs;
  final email = ''.obs;
  final phone = ''.obs;
  final secondTrade = false.obs;
  final userData = UserModel().obs;
  final profileModel = ProfileModel().obs;
  final profileDataFromAPi = DataPro().obs;
  final selectedNIDFront = File('').obs;
  var selectedImagePath = ''.obs;
  var selectedImageSize = ''.obs;
  final imagepath = ''.obs;
  var cropImagePath = ''.obs;
  var cropImageSize = ''.obs;
  final orgImageFile = File('').obs;
  final tradeImageFrontFile = File('').obs;
  final tradeImageBackFile = File('').obs;
  // Compress code
  var compressImagePath = ''.obs;
  var compressImageSize = ''.obs;
  final divisionId = ''.obs;
  final districtId = ''.obs;
  final thanaId = ''.obs;
  final unionId = ''.obs;
  final wordNo = ''.obs;
  TextEditingController dateInput = TextEditingController();
  final permanentAddress = ''.obs;
  final presentAddress = ''.obs;

  final divisions = <DivisionModel>[].obs;
  final divisionLoaded = false.obs;

  final districts = <DistrictModel>[].obs;

  final thanas = <ThanaModel>[].obs;

  final unions = <UnionModel>[].obs;

  @override
  Future<void> onInit() async {
    getAccountData();
    await getDivisions();
    LoadImage();
    getHotlineDetails();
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

  List<DistrictModel> filterList(e) {
    return districts.value.where((t) {
      return t.districtName == e;
    }).toList();
  }

  @override
  getThana() async {
    Ui.customLoaderDialog();
    _locationRepositoryInterface.getThana(districtId.value).then((resp) {
      Get.back();
      thanas.value = resp;
    });
  }

  getHotlineDetails() async {
    HotLineRepo().getHotline().then((resp) {
      hotline.value = resp;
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
        Get.showSnackbar(Ui.SuccessSnackBar(
            message: 'Information Saved Successfully'.tr, title: 'Success'.tr));
      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(
            message: "Information Couldn't Saved".tr, title: 'Error'.tr));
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

    try {
      final XFile? pickedFile =
          await ImagePicker().pickImage(source: imageSource);

      if (pickedFile != null) {
        selectedImagePath.value = pickedFile.path;
        selectedImageSize.value =
            ((await pickedFile.length()) / 1024 / 1024).toStringAsFixed(2) +
                " Mb";

        // Crop
        final croppedFile = await ImageCropper().cropImage(
          sourcePath: selectedImagePath.value,
          maxWidth: 512,
          maxHeight: 512,
          compressFormat: ImageCompressFormat.jpg,
        );

        if (croppedFile != null) {
          cropImagePath.value = croppedFile.path;
          cropImageSize.value =
              ((File(cropImagePath.value)).lengthSync() / 1024 / 1024)
                      .toStringAsFixed(2) +
                  " Mb";

          // Compress
          print('Compressing image at path: ${cropImagePath.value}');
          final dir = Directory.systemTemp;
          final targetPath =
              '${dir.absolute.path}/${cropImagePath.value.split('/').last}';
          final compressedFile = await FlutterImageCompress.compressAndGetFile(
            cropImagePath.value,
            targetPath,
            quality: 100,
            keepExif: false,
            autoCorrectionAngle: true,
            rotate: 0,
          );

          if (compressedFile != null) {
            compressImagePath.value = compressedFile.path;
            compressImageSize.value =
                ((File(compressImagePath.value)).lengthSync() / 1024 / 1024)
                        .toStringAsFixed(2) +
                    " Mb";

            // Convert to bytes
            List<int> bytes = await compressedFile.readAsBytes();

            if (type == 'org_image') {
              orgImageFile.value = File(compressedFile.path);

              // Assign and encode the image
              userData.value.org_image = base64Encode(bytes);
              userData.update((val) {});
              uploadImageController(userData.value.org_image);
            }
            if (type == 'trade_front') {
              tradeImageFrontFile.value = File(compressedFile.path);



              // Assign and encode the image
              userData.value.trade_license = base64Encode(bytes);
              userData.update((val) {});
              uploadTradeFrontController(userData.value.trade_license);
            }

            if (type == 'trade_back') {
              tradeImageBackFile.value = File(compressedFile.path);

              // Assign and encode the image
              userData.value.trade_license2 = base64Encode(bytes);
              userData.update((val) {});
              uploadTradeBackController(userData.value.trade_license2);
            }
            // Upload the image
          }
        }
      } else {
        // Handle the case where no image was picked
        Get.snackbar(
          'Error',
          'No image selected',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // Handle errors
      Get.snackbar(
        'Error',
        'Failed to pick image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void getImageAndroid13(ImageSource imageSource, String type) async {
    selectedImagePath = ''.obs;
    selectedImageSize = ''.obs;

    // Crop code
    cropImagePath = ''.obs;
    cropImageSize = ''.obs;

    // Compress code
    compressImagePath = ''.obs;
    compressImageSize = ''.obs;

    try {
      final XFile? pickedFile =
          await ImagePicker().pickImage(source: imageSource);

      if (pickedFile != null) {
        selectedImagePath.value = pickedFile.path;
        selectedImageSize.value =
            ((await pickedFile.length()) / 1024 / 1024).toStringAsFixed(2) +
                " Mb";

        // Crop
        final croppedFile = await ImageCropper().cropImage(
          sourcePath: selectedImagePath.value,
          maxWidth: 512,
          maxHeight: 512,
          compressFormat: ImageCompressFormat.jpg,
        );

        if (croppedFile != null) {
          cropImagePath.value = croppedFile.path;
          cropImageSize.value =
              ((File(cropImagePath.value)).lengthSync() / 1024 / 1024)
                      .toStringAsFixed(2) +
                  " Mb";

          // Compress
          print('Compressing image at path: ${cropImagePath.value}');
          final dir = Directory.systemTemp;
          final targetPath =
              '${dir.absolute.path}/${cropImagePath.value.split('/').last}';
          final compressedFile = await FlutterImageCompress.compressAndGetFile(
            cropImagePath.value,
            targetPath,
            quality: 100,
            keepExif: false,
            autoCorrectionAngle: true,
            rotate: 0,
          );

          if (compressedFile != null) {
            compressImagePath.value = compressedFile.path;
            compressImageSize.value =
                ((File(compressImagePath.value)).lengthSync() / 1024 / 1024)
                        .toStringAsFixed(2) +
                    " Mb";

            // Convert to bytes
            List<int> bytes = await compressedFile.readAsBytes();

            if (type == 'org_image') {
              orgImageFile.value = File(compressedFile.path);

              // Assign and encode the image
              userData.value.org_image = base64Encode(bytes);
              userData.update((val) {});
              uploadImageController(userData.value.org_image);
            }
            if (type == 'trade_front') {
              tradeImageFrontFile.value = File(compressedFile.path);

              // Assign and encode the image
              userData.value.trade_license = base64Encode(bytes);
              userData.update((val) {});
              uploadTradeFrontController(userData.value.trade_license);
            }

            if (type == 'trade_back') {
              tradeImageBackFile.value = File(compressedFile.path);

              // Assign and encode the image
              userData.value.trade_license2 = base64Encode(bytes);
              userData.update((val) {});
              uploadTradeBackController(userData.value.trade_license2);
            }

            // Upload the image
          }
        }
      } else {
        // Handle the case where no image was picked
        Get.snackbar(
          'Error',
          'No image selected',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // Handle errors
      Get.snackbar(
        'Error',
        'Failed to pick image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      //DateTime.now() - not to allow to choose before today.
      lastDate: DateTime(2100),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );

    if (pickedDate != null) {
      print(pickedDate);
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      print(formattedDate);
      dateInput.text = formattedDate;
      userData.value.dob = dateInput.text;
    } else {}
  }

  uploadImageController(image) {
    AccountSettingRepository().uplaodImage(org_image: image).then((value) {
      if (value["result"] == "success") {
        Get.showSnackbar(Ui.SuccessSnackBar(
            message: 'Organization Image Uploaded'.tr, title: 'Success'.tr));
        getAccountData();
      }
    });
  }

  uploadTradeFrontController(image) {
    AccountSettingRepository()
        .uplaodTradeFrontImage(org_image: image)
        .then((value) {
      if (value["result"] == "success") {
        Get.showSnackbar(Ui.SuccessSnackBar(
            message: 'Trade Image Uploaded'.tr, title: 'Success'.tr));
        getAccountData();
      }
    });
  }

  uploadTradeBackController(image) {
    AccountSettingRepository()
        .uplaodTradeBackImage(org_image: image)
        .then((value) {
      if (value["result"] == "success") {
        Get.showSnackbar(Ui.SuccessSnackBar(
            message: 'Trade Image Uploaded'.tr, title: 'Success'.tr));
        getAccountData();
      }
    });
  }

  @override
  getAccountData() async {
    divisionLoaded.value = false;
    _settingRepositoryInterface.accountInfo().then((resp) {
      print(resp);
      if (resp['status'] == "success") {
        print("kyc is ${resp['data']['kyc']}");

        kycStatus.value = resp['data']['kyc'];
        ProfileModel model = ProfileModel.fromJson(resp);
        profileDataFromAPi.value = model.data!;
        print("profile data are ${profileDataFromAPi.value.nid}");
      }
    });
  }
}
