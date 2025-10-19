import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';

import 'package:image_picker/image_picker.dart';
import 'package:paystation/app/models/buysell/add_product_model.dart';
import 'package:paystation/app/models/buysell/categoriesmodel.dart';
import 'package:paystation/app/repositories/buysell_repository.dart';
import 'package:paystation/common/ui.dart';
import 'package:flutter/material.dart';

class AddProductController extends GetxController {
  //TODO: Implement AddProductController

  final categoriesList = CategoriesModel().obs;
  final categoriesLaoded = false.obs;
  final subCategoriesList = SubCategoriesModel().obs;
  final categoryId = ''.obs;
  final subCategoryId = ''.obs;

  final addproductData = AddProductModel().obs;
  final productImage = [].obs;

  var selectedImagePath = ''.obs;
  var selectedImageSize = ''.obs;

  // Crop code
  var cropImagePath = ''.obs;
  var cropImageSize = ''.obs;

  // Compress code
  var compressImagePath = ''.obs;
  var compressImageSize = ''.obs;

  final image = [].obs;
  @override
  void onInit() {
    super.onInit();
    getCategoriesList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  addAProduct() async {
    BuySellRepository().addProduct(addproductData.value, image).then((response) {
      if (response['result'] == 'success') {
        Get.showSnackbar(
            Ui.SuccessSnackBar(message: response['message'], title: 'Success'.tr));
      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(message: response['message'], title: 'Error'));
      }
    });
  }

  getCategoriesList() async {
    BuySellRepository().getCategories().then((response) {
      if (response.result == 'success') {
        categoriesList.value = response;
        categoriesLaoded.value = true;
      } else {
        Get.showSnackbar(
            Ui.ErrorSnackBar(message: response.message.toString(), title: 'Error'));
      }
    }).catchError((onError) {
      throw (onError);
    });
  }

  getSubCategoriesList() async {
    Ui.customLoaderDialog();
    BuySellRepository().getSubCategories(categoryId.value).then((response) {
      Get.back();
      if (response.result == 'success') {
        subCategoriesList.value = response;
      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(message: 'Please try again', title: 'Error'));
      }
    }).catchError((onError) {
      throw (onError);
    });
  }

  Future<void> getImage(ImageSource imageSource) async {
    // Reset selection/compression state
    selectedImagePath.value = '';
    selectedImageSize.value = '';
    compressImagePath.value = '';
    compressImageSize.value = '';

    final pickedFile = await ImagePicker().pickImage(source: imageSource);

    if (pickedFile == null) {
      Get.snackbar(
        'Error',
        'No image selected',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Original selection info
    selectedImagePath.value = pickedFile.path;
    selectedImageSize.value =
        (File(selectedImagePath.value).lengthSync() / (1024 * 1024))
            .toStringAsFixed(2) +
            ' Mb';

    // Compress the original (no crop)
    final dir = Directory.systemTemp;
    final targetPath =
        '${dir.absolute.path}/${selectedImagePath.value.split('/').last}';

    final compressedFile = await FlutterImageCompress.compressAndGetFile(
      selectedImagePath.value,
      targetPath,
      quality: 100,
      keepExif: false,
      autoCorrectionAngle: true,
      rotate: 0,
    );

    // Use compressed if available; otherwise fall back to original
    final fileToUse = File(compressedFile?.path ?? selectedImagePath.value);

    if (compressedFile != null) {
      compressImagePath.value = compressedFile.path;
      compressImageSize.value =
          (fileToUse.lengthSync() / (1024 * 1024)).toStringAsFixed(2) + ' Mb';
    } else {
      // If compression plugin returns null, reflect original as "compressed"
      compressImagePath.value = selectedImagePath.value;
      compressImageSize.value = selectedImageSize.value;
    }

    image
      ..clear()
      ..add(fileToUse);

    // Optionally: call your upload here with fileToUse
    // await uploadImage(fileToUse);
  }

}
