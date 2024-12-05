import 'package:get/get.dart';
import 'package:paystation/app/models/data_model_product.dart';
import 'package:paystation/app/models/buysell/product_model.dart';

class ProductDetailsController extends GetxController {
  //TODO: Implement ProductDetailsController

  final productDetails = ProductData().obs;

  RxList<ProductDetailModel> productDetailList = <ProductDetailModel>[].obs;
  @override
  void onInit() {
    super.onInit();
    productDetails.value = Get.arguments;

    productDetailList.value = [
      ProductDetailModel(
          title: 'স্টক মূল্য',
          name:
              '৳ ${(productDetails.value.sellingPrice! * productDetails.value.quantity!)}',
          press: () {

          }),
      ProductDetailModel(
          title: 'ক্রয় মূল্য',
          name: '৳ ${productDetails.value.buyingPrice}',
          press: () {}),
      ProductDetailModel(
          title: 'বিক্রয় মূল্য',
          name: '৳ ${productDetails.value.sellingPrice}',
          press: () {}),
      ProductDetailModel(
          title: 'স্টক সংখ্যা', name: '${productDetails.value.quantity}', press: () {}),
      ProductDetailModel(
          title: 'ডিসকাউন্ট',
          name: '${productDetails.value.discountPercent ?? 0.0} %',
          press: () {}),
      ProductDetailModel(
          title: 'ভ্যাট',
          name: '${productDetails.value.vatPercent ?? 0.0}%',
          press: () {}),
      ProductDetailModel(
          title: 'পণ্যের পরিমাণ',
          name: '${productDetails.value.size} ${productDetails.value.unit}',
          press: () {}),
    ];
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
