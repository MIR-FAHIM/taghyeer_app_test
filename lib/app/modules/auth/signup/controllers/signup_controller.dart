import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
//import 'package:ml_kit_ocr/ml_kit_ocr.dart';
import 'package:paystation/app/models/businessTypeModel.dart';
import 'package:paystation/app/models/district_model.dart';
import 'package:paystation/app/models/icon_model.dart';
import 'package:paystation/app/models/nid_data_model.dart';
import 'package:paystation/app/models/service_fee_model.dart';
import 'package:paystation/app/models/thana_model.dart';
import 'package:paystation/app/models/union_model.dart';
import 'package:paystation/app/models/user_model.dart';
import 'package:paystation/app/modules/account_setting/repo/account_setting_repository.dart';
import 'package:paystation/app/modules/auth/login/repo/auth_repositories.dart';
import 'package:paystation/app/modules/auth/signup/repo/interface.dart';
import 'package:paystation/app/modules/auth/signup/repo/signup_repo.dart';
import 'package:paystation/app/modules/auth/signup/widgets/nid_number_input_widget.dart';
import 'package:paystation/app/modules/auth/signup/widgets/nid_verification_widget.dart';
import 'package:paystation/app/modules/auth/signup/widgets/password_widget.dart';
import 'package:paystation/app/modules/auth/signup/widgets/tradeL_verification_widget.dart';
import 'package:paystation/app/modules/auth/signup/widgets/user_detail_address_widget.dart';
import 'package:paystation/app/modules/auth/signup/widgets/user_details_widget.dart';

import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/location_service.dart';
import 'package:paystation/common/ui.dart';
import 'package:paystation/service/sharedpref_service.dart';
import 'package:sms_autofill/sms_autofill.dart';

class SignupController extends GetxController {
  //TODO: Implement SignupController
  final SignupRepositoryInterface _signupRepositoryInterface = SignupRepository();
  final count = 0.obs;
  final hidePassword = true.obs;
  final secondTrade = false.obs;
  final hideConfirmPassword = true.obs;
  final userData = UserModel().obs;
  final signupCompleted = true.obs;

  final nidData = NIDDataModel().obs;

  final businessTypes = <BusinessTypeModel>[].obs;

  final districtsTypes = <DistrictModel>[].obs;

  final serviceCharge = <ServiceFeeModel>[].obs;

  final thanas = <ThanaModel>[].obs;

  final unions = <UnionModel>[].obs;

  final postalCode = ''.obs;

  var service_fee_type = ''.obs;

  final openingHour = '09'.obs;
  final openingMin = '01'.obs;

  final closingHour = '09'.obs;
  final closingMin = '01'.obs;

  final openingAMPM = 'AM'.obs;
  final closingAMPM = 'PM'.obs;

  late GlobalKey<FormState> registerFormKey;

  late GlobalKey<FormState> userinfo;
  late GlobalKey<FormState> usernid;

  late TextEditingController textEditingController;

  final simOperator = ''.obs;

  var imageList = [].obs;

  RxBool userReviewed = true.obs;
  var selectedImagePath = ''.obs;
  var selectedImageSize = ''.obs;

  // var locationPermission = ''.obs;

  var lat = ''.obs;
  var lang = ''.obs;
  var addresses = ''.obs;

  // Crop code
  var cropImagePath = ''.obs;
  var cropImageSize = ''.obs;

  // Compress code
  var compressImagePath = ''.obs;
  var compressImageSize = ''.obs;

  final currentIndex = 0.obs;

  // int ocrCamera = FlutterMobileVision.CAMERA_BACK;
  String text = "TEXT";

  //final textDetector = GoogleMlKit.vision.textDetector();

  // Create an Instance of [MlKitOcr]
  // final textDetector = MlKitOcr();

  final selectedNIDFront = File('').obs;

  final dateOfBirth = ''.obs;

  final serviceFeeTypeId = ''.obs;

  final nidFound = ''.obs;
  TextEditingController dateInput = TextEditingController();
  final pages = [
    NidVerificationWidget(),
    NIDInputWidget(),
    TradeLVerificationWidget(),
    UserDetailsWidget(),
    UserDetailsAddressWidget(),

    PasswordWidget(),
    // MerchantImageWidget(),
  ];
  @override
  Future<void> onInit() async {
    super.onInit();
    print("my number is ${SharedPreff.to.prefss.getString("mobile")}");
    getBusinessType();
    getDistrictList();
    registerFormKey = GlobalKey<FormState>();
    userinfo = GlobalKey<FormState>();
    usernid = GlobalKey<FormState>();
    userData.value.customerMobileNumber = Get.arguments[0];
    serviceFeeTypeId.value = Get.arguments[1];
    userData.value.service_fee_type = Get.arguments[1];
    print('userData.value.service_fee_type: ${serviceFeeTypeId.value}');

    //getServiceFeeList();



    // userData.value.customerMobileNumber = Get.arguments['mobileNumber'];

    // locationPermission.value = Get.arguments['locationPermission'];

    // print(Get.arguments['mobileNumber']);
    // print(Get.arguments['locationPermission']);

    userData.value.openingTime = openingHour.value + ':' + openingMin.value + ' AM';
    userData.value.closingTime = closingHour.value + ':' + closingMin.value + ' AM';

//Operator ID
    // userData.value.operator_id = '1';

    userData.value.lati = '0';
    userData.value.longi = '0';

    // if (Get.arguments['locationPermission'] == 'true') {
    //   await getCurrentPosition();
    // } else {
    //   userData.value.lati = '0';
    //   userData.value.longi = '0';
    // }

    // if (locationPermissionCheck == '1') {

    // } else {}

    textEditingController = TextEditingController();
    print('hello$count');
    // printSimCardsData();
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

  // nidRead() async {
  //   final inputImage = InputImage.fromFile(selectedNIDFront.value);
  //   final RecognisedText recognisedText = await textDetector.processImage(inputImage);
  //
  //   String text = recognisedText.text;
  //   for (TextBlock block in recognisedText.blocks) {
  //     final Rect rect = block.rect;
  //     final List<Offset> cornerPoints = block.cornerPoints;
  //     final String text = block.text;
  //     final List<String> languages = block.recognizedLanguages;
  //
  //     for (TextLine line in block.lines) {
  //       // Same getters as TextBlock
  //       print('nid line: ${line.text}');
  //       if (line.text.contains('ID NO:')) {
  //         userData.value.nid = line.text.replaceAll('ID NO:', '').trim();
  //
  //         print('nid no: ${line.text.replaceAll('ID NO:', '').replaceAll(' ', '')}');
  //       }
  //       // else if (line.text.contains('NID No') || line.text.contains('NID NO')) {
  //       //   print('nid no: ${line.text.replaceAll('NID No', '').trim()}');
  //       // }
  //       else {
  //         final exp = RegExp(r'(\d{10})');
  //
  //         userData.value.nid = exp.stringMatch(line.text.replaceAll(' ', ''));
  //
  //         print('nid nid: ${userData.value.nid}');
  //       }
  //
  //       if (line.text.contains('Date of Birth:')) {
  //         dateOfBirth.value = line.text.replaceAll('Date of Birth:', '');
  //         var dob = dateOfBirth.value.split(' ');
  //         for (int i = dob.length - 1; i >= 0; i--) {
  //           if (dob[i - 1] == 'Jan') {
  //             userData.value.dob = dob[i] + '-' + '01' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Feb') {
  //             userData.value.dob = dob[i] + '-' + '02' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'March') {
  //             userData.value.dob = dob[i] + '-' + '03' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'April') {
  //             userData.value.dob = dob[i] + '-' + '04' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'May') {
  //             userData.value.dob = dob[i] + '-' + '05' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'June') {
  //             userData.value.dob = dob[i] + '-' + '06' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'July') {
  //             userData.value.dob = dob[i] + '-' + '07' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Aug') {
  //             userData.value.dob = dob[i] + '-' + '08' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Sept') {
  //             userData.value.dob = dob[i] + '-' + '09' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Oct') {
  //             userData.value.dob = dob[i] + '-' + '10' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Nov') {
  //             userData.value.dob = dob[i] + '-' + '11' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Dec') {
  //             userData.value.dob = dob[i] + '-' + '12' + '-' + dob[i - 2];
  //             break;
  //           }
  //         }
  //         print('date of birth: ${userData.value.dob}');
  //       }
  //       // else if (line.text.contains('NID No') || line.text.contains('NID NO')) {
  //       //   print('nid no: ${line.text.replaceAll('NID No', '').trim()}');
  //       // }
  //       else if (line.text.contains('Jan') ||
  //           line.text.contains('Feb') ||
  //           line.text.contains('March') ||
  //           line.text.contains('April') ||
  //           line.text.contains('May') ||
  //           line.text.contains('June') ||
  //           line.text.contains('July') ||
  //           line.text.contains('Aug') ||
  //           line.text.contains('Sept') ||
  //           line.text.contains('Oct') ||
  //           line.text.contains('Nov') ||
  //           line.text.contains('Dec')) {
  //         var dob = line.text.split(' ');
  //         for (int i = dob.length - 1; i >= 0; i--) {
  //           if (dob[i - 1] == 'Jan') {
  //             userData.value.dob = dob[i] + '-' + '01' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Feb') {
  //             userData.value.dob = dob[i] + '-' + '02' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'March') {
  //             userData.value.dob = dob[i] + '-' + '03' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'April') {
  //             userData.value.dob = dob[i] + '-' + '04' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'May') {
  //             userData.value.dob = dob[i] + '-' + '05' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'June') {
  //             userData.value.dob = dob[i] + '-' + '06' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'July') {
  //             userData.value.dob = dob[i] + '-' + '07' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Aug') {
  //             userData.value.dob = dob[i] + '-' + '08' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Sept') {
  //             userData.value.dob = dob[i] + '-' + '09' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Oct') {
  //             userData.value.dob = dob[i] + '-' + '10' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Nov') {
  //             userData.value.dob = dob[i] + '-' + '11' + '-' + dob[i - 2];
  //             break;
  //           } else if (dob[i - 1] == 'Dec') {
  //             userData.value.dob = dob[i] + '-' + '12' + '-' + dob[i - 2];
  //             break;
  //           }
  //         }
  //
  //         print('dob dob: ${userData.value.dob}');
  //       }
  //
  //       for (TextElement element in line.elements) {}
  //     }
  //   }
  //
  //   duplicateNIDCheck();
  //
  //   // print('nid data: ${text}');
  // }

  void duplicateNIDCheck() async {
    Ui.customLoaderDialog();
    AuthRepository().duplicateNIDCheck(userData.value.nid!).then((response) {
      Get.back();
      nidFound.value = response['result'].toString();

      if (response['result'].toString() == '1') {
        Get.showSnackbar(Ui.ErrorSnackBar(message: response['message'], title: 'Error'));
      } else {
        Get.showSnackbar(Ui.SuccessSnackBar(message: response['message'], title: 'Success'));
      }
    }).catchError((onError) {
      Get.back();
      Get.showSnackbar(Ui.ErrorSnackBar(message: 'Please take clear image of your NID'.tr, title: 'Error'));
    });
  }

  Future selectDate() async {
    DateTime selectedDate = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate, // Refer step 1
      firstDate: DateTime(1950),
      lastDate: DateTime(2023),
    );
    if (picked != null && picked != selectedDate) selectedDate = picked;
    userData.value.dob = DateFormat('dd-MM-yyyy').format(selectedDate);
    userData.update((val) {});
    print(DateFormat('dd-MM-yyyy').format(selectedDate));
  }

  Future nidVerify() async {
    print('nid numberss : ${userData.value.nid!}');
    print('date of birthss : ${dateInput.text}');
    Ui.customLoaderDialog();
    try {
      AuthRepository().nidVerification(userData.value.nid!, dateInput.text).then((resp) {
        print('from porichoy: ${resp.status}');
        print('from porichoy: ${resp.transactionId}');
        Get.back();
        if (resp.status == 'YES') {
          nidData.value = resp;
          userData.value.name = nidData.value.data!.nid!.fullNameEN!;
          userData.update((val) {});

          currentIndex.value++;
        } else {
          Get.showSnackbar(Ui.ErrorSnackBar(message: 'Invalid NID No.'.tr, title: 'Error'));
        }
      });
    } catch (e) {
      Get.back();
      Get.showSnackbar(Ui.ErrorSnackBar(message: 'Invalid NID No.'.tr, title: 'Error'));
    }
  }

  // Serial number: 8988013204546851685
  // I/flutter ( 7467): Serial number: 89880021709044527786
  Future tryPasteCurrentPhone() async {
    try {
      final autoFill = SmsAutoFill();
      final phone = await autoFill.hint;

      userData.value.customerMobileNumber = phone;

      textEditingController.text = phone ?? '+880';
      userData.value.customerMobileNumber != textEditingController.text;

      userData.update((val) {});
      for (var item in simOperators) {
        print(item.title);
        if (userData.value.customerMobileNumber!.length > 3) {
          if (userData.value.customerMobileNumber!.substring(3, 6) == item.title) {
            print(userData.value.customerMobileNumber!.substring(3, 6) == item.title);
            simOperator.value = item.image!;
          }
        }
      }
    } on PlatformException catch (e) {
      print('Failed to get mobile number because of: ${e.message}');
    }
  }

  // void printSimCardsData() async {
  //   print("simData");
  //   try {
  //     SimData simData = await SimDataPlugin.getSimData();
  //     for (var s in simData.cards) {
  //       print('Serial number: ${s.serialNumber}');
  //       print('Serial number: ${s.carrierName}');
  //       print('Phone number: ${s.phoneNumber}');
  //     }
  //   } on PlatformException catch (e) {
  //     print("error! code: ${e.code} - message: ${e.message}");
  //   }
  // }

  Widget get currentPage => pages[currentIndex.value];

  void changePage(int page) {
    currentIndex.value = page;
  }

  getServiceFeeList() async {
    // favBillerLoaded.value = false;
    AccountSettingRepository().getServiceFee().then((resp) {
      // serviceCharge.value = resp;
      // userData.value.service_fee_type =
      //     serviceCharge[0].service_fee_type_id!.toString();

      // favBillerLoaded.value = true;
    });
  }

  getBusinessType() async {
    print("my business typr are started ");
    _signupRepositoryInterface.getBusinessType().then((resp) {
      print("my business typr are started  $resp");
      businessTypes.value = resp;
      print(businessTypes.length);
      // userData.value.businessType = businessTypes[0].id!.toString();
    });
  }

  getDistrictList() async {
    _signupRepositoryInterface.getdistrictType().then((resp) {
      districtsTypes.value = resp;
      print(districtsTypes.length);
      userData.value.districts = districtsTypes[0].id!.toString();
      print("userData.value.districts");
      print('sssssss:  ${userData.value.districts}');
    });
  }

  getThanaUpojila() async {
    Ui.customLoaderDialog();
    _signupRepositoryInterface.getThana(userData.value.districts).then((resp) {
      Get.back();
      thanas.value = resp;
      userData.value.thana = thanas[0].id!.toString();
    });
  }

  getUnion() async {
    Ui.customLoaderDialog();
    _signupRepositoryInterface.getUnion(userData.value.thana).then((resp) {
      Get.back();
      unions.value = resp;
      userData.value.union = thanas[0].id!.toString();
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

      if (type == 'nid_front') {
        selectedNIDFront.value = File(compressedFile.path);
        // nidRead();

        userData.value.nid_front = base64Encode(bytes);
        userData.update((val) {});
      } else if (type == 'nid_back') {
        userData.value.nid_back = base64Encode(bytes);
        userData.update((val) {});
      } else if (type == 'trade') {
        userData.value.trade_license = base64Encode(bytes);
        userData.update((val) {});
      } else if (type == 'trade2') {
        userData.value.trade_license2 = base64Encode(bytes);
        userData.update((val) {});
      }

      // if (type == 'user') {
      //   userData.value.image = base64Encode(bytes);
      //   userData.update((val) {});
      // }

      print(userData.value.nid_front);

      debugPrint(userData.value.nid_front);

      debugPrint('nid_front : ${userData.value.nid_front}');

      debugPrint(userData.value.nid_front, wrapWidth: 2024);

      log('data: ${userData.value.nid_front}');

      // uploadImage(compressedFile);
    } else {
      Get.snackbar('Error', 'No image selected', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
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


    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    if (result != null) {
      selectedImagePath.value = result.files.first.path.toString();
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

      if (type == 'nid_front') {
        selectedNIDFront.value = File(compressedFile.path);
        // nidRead();

        userData.value.nid_front = base64Encode(bytes);
        userData.update((val) {});
      } else if (type == 'nid_back') {
        userData.value.nid_back = base64Encode(bytes);
        userData.update((val) {});
      } else if (type == 'trade') {
        userData.value.trade_license = base64Encode(bytes);
        userData.update((val) {});
      } else if (type == 'trade2') {
        userData.value.trade_license2 = base64Encode(bytes);
        userData.update((val) {});
      }

      // if (type == 'user') {
      //   userData.value.image = base64Encode(bytes);
      //   userData.update((val) {});
      // }

      print(userData.value.nid_front);

      debugPrint(userData.value.nid_front);

      debugPrint('nid_front : ${userData.value.nid_front}');

      debugPrint(userData.value.nid_front, wrapWidth: 2024);

      log('data: ${userData.value.nid_front}');

      // uploadImage(compressedFile);
    } else {
      Get.snackbar('Error', 'No image selected', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
  changeSimLogo() {
    simOperators.map((item) {
      if (userData.value.customerMobileNumber!.substring(3, 6) == item.title) {
        print(userData.value.customerMobileNumber!.substring(3, 6) == item.title);
        simOperator.value = item.image!;
      }
    });
  }

  // Future<void> getCurrentPosition() async {
  //   LocationPermission permission;
  //   // permission = await Geolocator.requestPermission();
  //   // // permission = await Geolocator.checkPermission();

  //   // if (permission == LocationPermission.denied) {
  //   //   permission = await Geolocator.requestPermission();
  //   // }
  //   Position position = await Geolocator.getCurrentPosition(
  //     desiredAccuracy: LocationAccuracy.high,
  //   );
  //   if (position != null) {
  //     lat.value = position.latitude.toString();
  //     ;
  //     lang.value = position.longitude.toString();
  //     ;
  //     userData.value.lati = position.latitude.toString();
  //     userData.value.longi = position.longitude.toString();
  //     List<Placemark> placemarks =
  //         await placemarkFromCoordinates(position.latitude, position.longitude);
  //     Placemark place = placemarks[0];
  //     addresses.value =
  //         '${place.name}, ${place.subLocality}, ${place.locality}';
  //   } else {
  //     print('permission not allowed');
  //   }
  // }

  // Future<void> determinePosition() async {
  //   bool serviceEnabled;
  //   LocationPermission permission;

  //   // Test if location services are enabled.
  //   serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //   if (!serviceEnabled) {
  //     // Location services are not enabled don't continue
  //     // accessing the position and request users of the
  //     // App to enable the location services.
  //     //return Future.error('Location services are disabled.');
  //     openAppSettings();
  //   }

  //   permission = await Geolocator.checkPermission();
  //   if (permission == LocationPermission.denied) {
  //     permission = await Geolocator.requestPermission();
  //     if (permission == LocationPermission.denied) {
  //       // Permissions are denied, next time you could try
  //       // requesting permissions again (this is also where
  //       // Android's shouldShowRequestPermissionRationale
  //       // returned true. According to Android guidelines
  //       // your App should show an explanatory UI now.
  //       //return Future.error('Location permissions are denied');

  //       openAppSettings();
  //     }
  //   }

  //   if (permission == LocationPermission.deniedForever) {
  //     // Permissions are denied forever, handle appropriately.
  //     // return Future.error('Location permissions are permanently denied, we cannot request permissions.');
  //     openAppSettings();
  //   }

  //   // When we reach here, permissions are granted and we can
  //   // continue accessing the position of the device.
  //   print('location');
  //   await Geolocator.getCurrentPosition(
  //           desiredAccuracy: LocationAccuracy.best,
  //           forceAndroidLocationManager: true)
  //       .then((Position position) {
  //     userData.value.lati = position.latitude.toString();
  //     userData.value.longi = position.longitude.toString();
  //     print('latitude : $position.latitude');
  //     print('longitude: $position.longitude');
  //     lat.value = position.latitude.toString();
  //     lang.value = position.longitude.toString();
  //   }).catchError((e) {
  //     print(e);
  //   });
  //   update();
  // }

  void register(num) async {
    Get.focusScope!.unfocus();
    if (Get.find<LocationService>().currentLocation['lat'] == null) {
      Get.find<LocationService>().determinePosition();
    }
    if (registerFormKey.currentState!.validate()) {
      registerFormKey.currentState!.save();
      signupCompleted.value = false;
      Ui.customLoaderDialog();
      print(userData.value.lati);
      print(userData.value.longi);
      var data = {
        // 'nid_front': userData.value.nid_front,
        // 'nid_back': userData.value.nid_front,
        //controller.userData.value.customerMobileNumber
        'mobile_no': num,
        'customer_name': userData.value.name ?? 'No Data',
        'personal_mobile': userData.value.personalMobile,
        'nid': userData.value.nid,
        'dob': dateInput.text,
        'outlet_name': userData.value.outletName,
        'outlet_address': 'Bangladesh',
        'business_type': userData.value.businessType,
        'district_id': userData.value.districts,
        'thana_id': userData.value.thana,
        'union_id': userData.value.union,
        'post_code': userData.value.post_code,
        'service_fee_type': serviceFeeTypeId.value,
        'password': userData.value.password,
        'imei': Get.find<LocationService>().imei.value,
        'customer_latitude': Get.find<LocationService>().currentLocation['lat'].toString() ?? '',
        'customer_longitude': Get.find<LocationService>().currentLocation['lng'].toString() ?? '',
        'nid_front': userData.value.nid_front,
        'nid_back': userData.value.nid_back,
        'trade_license': userData.value.trade_license,
        'remark': "Merchant"
      };

      try {
        _signupRepositoryInterface.userRegistration(data).then((response) {
          if (response['result'] == 'success') {
            Get.back();
            Get.showSnackbar(Ui.SuccessSnackBar(
              message: 'Registration Successful',
              title: 'Success',
            ));
            Get.offAndToNamed(Routes.LOGIN, arguments: num);
          } else {
            Get.back();
            Get.showSnackbar(Ui.ErrorSnackBar(message: response['message'], title: response['result'].toString().toUpperCase()));
          }
        });
        signupCompleted.value = true;
      } catch (e) {
        Get.back();
        Get.showSnackbar(Ui.ErrorSnackBar(message: 'Registration Failed'.tr, title: 'Error'.tr));
        print(e.toString());
      }
    }
  }
}
