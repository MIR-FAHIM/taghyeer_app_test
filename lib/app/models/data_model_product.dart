import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';

class ProductDetailModel {
  String? title;
  String? name;

  VoidCallback? press;

  ProductDetailModel({this.title, this.name, this.press});
}

List<ProductDetailModel> productDetail = [
  ProductDetailModel(
      title: 'স্টক মূল্য',
      name: '৳ ৪৯৫০',
      press: () {
        Get.toNamed(Routes.ELECTRICITY_BILL);
      }),
  ProductDetailModel(
      title: 'ক্রয় মূল্য',
      name: '৳ ৪৫০',
      press: () {
        Get.toNamed(Routes.WATER_BILL);
      }),
  ProductDetailModel(
      title: 'বিক্রয় মূল্য',
      name: '৳ ৫০০',
      press: () {
        Get.toNamed(Routes.GAS_BILL);
      }),
  ProductDetailModel(
      title: 'স্টক সংখ্যা',
      name: '১১',
      press: () {
        Get.toNamed(Routes.TELEPHONE_BILL);
      }),
  ProductDetailModel(
      title: 'ডিসকাউন্ট',
      name: '১%',
      press: () {
        Get.toNamed(Routes.DTH_BILL);
      }),
  ProductDetailModel(
      title: 'ওয়ারেন্টি',
      name: '৫ মাস',
      press: () {
        Get.toNamed(Routes.INTERNET_BILL);
      }),
  ProductDetailModel(
      title: 'ভ্যাট',
      name: '২%',
      press: () {
        Get.toNamed(Routes.TELEPHONE_BILL);
      }),
  ProductDetailModel(
      title: 'পণ্যের পরিমাণ',
      name: '১ কেজি',
      press: () {
        Get.toNamed(Routes.INTERNET_BILL);
      }),
];
