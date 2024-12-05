import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:paystation/app/modules/global_widgets/drop_down_search_widget.dart';
import 'package:paystation/app/modules/global_widgets/text_field_widget.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controllers/account_setting_controller.dart';
import 'package:flutter/cupertino.dart';

class AccountSettingView extends GetView<AccountSettingController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Text('Merchant Profile'.tr),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () => Get.back(),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.divisionLoaded.isTrue) {
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 20,
                ),

                InkWell(
                  onTap: () {
                    showPicker(context, 'org_image');
                  },
                  child: Column(
                    children: [
                      Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              width: 2,
                              color: AppColors.themeAppColor,
                            ),
                          ),
                          child: Get.find<AuthService>()
                                  .currentUser
                                  .value
                                  .orgImage!
                                  .isNotEmpty
                              ? CachedNetworkImage(
                                  imageUrl: Get.find<AuthService>()
                                      .currentUser
                                      .value
                                      .orgImage!,
                                  imageBuilder: (context, imageProvider) =>
                                      Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      image: DecorationImage(
                                        image: imageProvider,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  placeholder: (context, url) => const Padding(
                                    padding: EdgeInsets.all(5.0),
                                    child: Image(
                                      image:
                                          AssetImage('assets/icons/user.png'),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      const Padding(
                                    padding: EdgeInsets.all(5.0),
                                    child: Image(
                                      image:
                                          AssetImage('assets/icons/user.png'),
                                    ),
                                  ),
                                )
                              : Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: ClipRRect(
                                      borderRadius: BorderRadius.circular(30),
                                      child: Center(
                                          child: Text(
                                        "Add Logo",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ))),
                                )),
                      Get.find<AuthService>()
                              .currentUser
                              .value
                              .orgImage!
                              .isNotEmpty
                          ? Text(
                              "Change Logo",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            )
                          : Container()
                    ],
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                controller.kycStatus.value != 2
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                                "Your Account is not verified yet, For more informations please contact with",
                                style: TextStyle(color: Colors.red)),
                          ),
                          controller.hotline.value.phone == null
                              ? Container()
                              : Card(
                                  color: Colors.white.withOpacity(.4),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.only(
                                              top: 10,
                                              bottom: 8,
                                              left: 8,
                                              right: 8),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            boxShadow: [
                                              BoxShadow(
                                                  color: AppColors.themeAppColor
                                                      .withOpacity(0.2),
                                                  blurRadius: 2,
                                                  offset: Offset(0, 2)),
                                            ],
                                            //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                width: Get.size.width * .3,
                                                child: Text(
                                                    controller
                                                        .hotline.value.phone!,
                                                    style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  launch(
                                                      "tel://${controller.hotline.value.phone!}");
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.grey.shade100,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            50),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Image(
                                                      image: AssetImage(
                                                          'assets/hotline/call.png'),
                                                      height: 20,
                                                      width: 20,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.only(
                                              top: 10,
                                              bottom: 8,
                                              left: 8,
                                              right: 8),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            boxShadow: [
                                              BoxShadow(
                                                  color: AppColors.themeAppColor
                                                      .withOpacity(0.2),
                                                  blurRadius: 2,
                                                  offset: Offset(0, 2)),
                                            ],
                                            //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                width: Get.size.width * .5,
                                                child: Text(
                                                    controller
                                                        .hotline.value.email!,
                                                    style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  launch(
                                                      'mailto:${controller.hotline.value.email!}?subject=&body=');
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.grey.shade100,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            30),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Image(
                                                      image: AssetImage(
                                                          'assets/hotline/mail.png'),
                                                      height: 20,
                                                      width: 20,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                        ],
                      )
                    : Container(),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 20),
                  margin: const EdgeInsets.only(
                      left: 15, right: 15, top: 15, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.themeAppColor.withOpacity(0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 2)),
                    ],
                  ),
                  child: TextFormField(
                    //controller: controller.descController,
                    keyboardType: TextInputType.text,
                    style: Get.textTheme.bodyMedium,

                    initialValue:
                        Get.find<AuthService>().currentUser.value.outletName ??
                            '',
                    readOnly: true,
                    obscureText: false,
                    textAlign: TextAlign.start,
                    cursorColor: AppColors.themeAppColor,
                    onChanged: (input) {
                      controller.name.value = input;
                    },

                    decoration: InputDecoration(
                      hintText: "Store Name".tr,
                      prefixIcon: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/icons/store.png',
                            height: 25,
                            width: 25,
                            color: AppColors.themeAppColor,
                          ),
                        ),
                      ).marginAll(5),
                      contentPadding: const EdgeInsets.all(0),
                      focusColor: AppColors.themeAppColor,
                      border:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      enabledBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 20),
                  margin: const EdgeInsets.only(
                      left: 15, right: 15, top: 15, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.themeAppColor.withOpacity(0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 2)),
                    ],
                  ),
                  child: TextFormField(
                    //controller: controller.descController,
                    keyboardType: TextInputType.text,
                    style: Get.textTheme.bodyMedium,

                    initialValue: Get.find<AuthService>()
                            .currentUser
                            .value
                            .customerName ??
                        '',
                    readOnly: true,
                    obscureText: false,
                    textAlign: TextAlign.start,
                    cursorColor: AppColors.themeAppColor,
                    onChanged: (input) {
                      controller.name.value = input;
                    },
                    decoration: InputDecoration(
                      hintText: "Merchant Name".tr,
                      prefixIcon: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/images/user.png',
                            height: 25,
                            width: 25,
                            color: AppColors.themeAppColor,
                          ),
                        ),
                      ).marginAll(5),
                      contentPadding: const EdgeInsets.all(0),
                      focusColor: AppColors.themeAppColor,
                      border:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      enabledBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 20),
                  margin: const EdgeInsets.only(
                      left: 15, right: 15, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.themeAppColor.withOpacity(0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 2)),
                    ],
                  ),
                  child: TextFormField(
                    initialValue:
                        "ID: ${Get.find<AuthService>().currentUser.value.id.toString()}" ??
                            '',
                    //controller: controller.descController,
                    keyboardType: TextInputType.text,
                    style: Get.textTheme.bodyMedium,
                    readOnly: true,
                    obscureText: false,
                    textAlign: TextAlign.start,
                    cursorColor: AppColors.themeAppColor,
                    onChanged: (input) {
                      controller.id.value = input;
                    },
                    decoration: InputDecoration(
                      hintText: "Merchant ID".tr,
                      prefixIcon: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/images/nid.png',
                            height: 25,
                            width: 25,
                            color: AppColors.themeAppColor,
                          ),
                        ),
                      ).marginAll(5),
                      contentPadding: const EdgeInsets.all(0),
                      focusColor: AppColors.themeAppColor,
                      border:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      enabledBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 20),
                  margin: const EdgeInsets.only(
                      left: 15, right: 15, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.themeAppColor.withOpacity(0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 2)),
                    ],
                  ),
                  child: TextFormField(
                    initialValue: 'NO DATA',
                    //controller: controller.descController,
                    keyboardType: TextInputType.text,
                    readOnly: true,
                    style: Get.textTheme.bodyMedium,
                    obscureText: false,
                    textAlign: TextAlign.start,
                    cursorColor: AppColors.themeAppColor,
                    onChanged: (input) {
                      controller.email.value = input;
                    },
                    decoration: InputDecoration(
                      hintText: "Merchant Email".tr,
                      prefixIcon: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/icons/email.png',
                            height: 25,
                            width: 25,
                            color: AppColors.themeAppColor,
                          ),
                        ),
                      ).marginAll(5),
                      contentPadding: const EdgeInsets.all(0),
                      focusColor: AppColors.themeAppColor,
                      border:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      enabledBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 20),
                  margin: const EdgeInsets.only(
                      left: 15, right: 15, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.themeAppColor.withOpacity(0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 2)),
                    ],
                  ),
                  child: TextFormField(
                    //controller: controller.descController,
                    keyboardType: TextInputType.text,
                    initialValue:
                        "NID: ${controller.profileDataFromAPi.value.nid}" ?? '',
                    style: Get.textTheme.bodyMedium,
                    obscureText: false,
                    readOnly: true,
                    textAlign: TextAlign.start,
                    cursorColor: AppColors.themeAppColor,
                    onChanged: (input) {
                      controller.profileDataFromAPi.value.nid = input;
                    },
                    decoration: InputDecoration(
                      hintText: "Merchant NID Number".tr,
                      prefixIcon: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/images/nid.png',
                            height: 20,
                            width: 20,
                            color: AppColors.themeAppColor,
                          ),
                        ),
                      ).marginAll(5),
                      contentPadding: const EdgeInsets.all(0),
                      focusColor: AppColors.themeAppColor,
                      border:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      enabledBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 20),
                  margin: const EdgeInsets.only(
                      left: 15, right: 15, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.themeAppColor.withOpacity(0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 2)),
                    ],
                  ),
                  child: TextFormField(
                    //controller: controller.descController,
                    keyboardType: TextInputType.text,
                    initialValue:
                        "Trade: ${controller.profileDataFromAPi.value.tradeLicenseNum}" ??
                            'No Data',
                    style: Get.textTheme.bodyMedium,
                    obscureText: false,
                    readOnly: true,
                    textAlign: TextAlign.start,
                    cursorColor: AppColors.themeAppColor,
                    onChanged: (input) {
                      controller.profileDataFromAPi.value.tradeLicenseNum =
                          input;
                    },
                    decoration: InputDecoration(
                      hintText: "Merchant TRADE Number".tr,
                      prefixIcon: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/images/nid.png',
                            height: 20,
                            width: 20,
                            color: AppColors.themeAppColor,
                          ),
                        ),
                      ).marginAll(5),
                      contentPadding: const EdgeInsets.all(0),
                      focusColor: AppColors.themeAppColor,
                      border:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      enabledBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 20),
                  margin: const EdgeInsets.only(
                      left: 15, right: 15, top: 10, bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.themeAppColor.withOpacity(0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 2)),
                    ],
                  ),
                  child: TextFormField(
                    //controller: controller.descController,
                    keyboardType: TextInputType.text,
                    initialValue:
                        "Trade Expire: ${controller.profileDataFromAPi.value.tradeExpireDate}" ??
                            'No Data',
                    style: Get.textTheme.bodyMedium,
                    obscureText: false,
                    readOnly: true,
                    textAlign: TextAlign.start,
                    cursorColor: AppColors.themeAppColor,
                    onChanged: (input) {
                      controller.profileDataFromAPi.value.tradeLicenseNum =
                          input;
                    },
                    decoration: InputDecoration(
                      hintText: "Merchant TRADE Number".tr,
                      prefixIcon: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/images/nid.png',
                            height: 20,
                            width: 20,
                            color: AppColors.themeAppColor,
                          ),
                        ),
                      ).marginAll(5),
                      contentPadding: const EdgeInsets.all(0),
                      focusColor: AppColors.themeAppColor,
                      border:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                      enabledBorder:
                          const OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
                //   trade
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.only(
                          top: 10, bottom: 14, left: 20, right: 20),
                      margin: const EdgeInsets.only(
                          left: 15, right: 15, top: 10, bottom: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.themeAppColor.withOpacity(0.2),
                              blurRadius: 2,
                              offset: const Offset(0, 2)),
                        ],
                        //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "First Page of Trade License".tr,
                                style: TextStyle(
                                  fontSize: 14,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  showPopup(context, 'trade');
                                },
                                child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryColor,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    height: Get.height * .03,
                                    width: Get.width * .25,
                                    child: Center(
                                        child: Text("Edit",
                                            style: TextStyle(
                                                color: Colors.white)))),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          controller.profileDataFromAPi.value.tradeFront == null
                              ? controller.userData.value.trade_license != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.memory(
                                        base64Decode(
                                          controller
                                              .userData.value.trade_license!,
                                        ),
                                        height: Get.size.width * .3,
                                        width: Get.size.width,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Stack(
                                      children: [
                                        Image.asset(
                                          'assets/images/nid.png',
                                          height: Get.size.width * .35,
                                          width: Get.size.width,
                                          color: Colors.grey,
                                        ),
                                        Positioned(
                                            bottom: 10,
                                            right: 80,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  color:
                                                      AppColors.themeAppColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          50)),
                                              child: const Padding(
                                                padding: EdgeInsets.all(8.0),
                                                child: Icon(
                                                  Icons.camera_alt,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ))
                                      ],
                                    )
                              : CachedNetworkImage(
                                  imageUrl:
                                      "https://shl.com.bd/uploads/nid/${controller.profileDataFromAPi.value.tradeFront}",
                                  imageBuilder: (context, imageProvider) =>
                                      Container(
                                    height: Get.height * .3,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        image: imageProvider,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  placeholder: (context, url) => const Padding(
                                    padding: EdgeInsets.all(5.0),
                                    child: Image(
                                      image:
                                          AssetImage('assets/icons/user.png'),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      const Padding(
                                    padding: EdgeInsets.all(5.0),
                                    child: Image(
                                      image:
                                          AssetImage('assets/icons/user.png'),
                                    ),
                                  ),
                                )
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.only(
                          top: 10, bottom: 14, left: 20, right: 20),
                      margin: const EdgeInsets.only(
                          left: 15, right: 15, top: 10, bottom: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.themeAppColor.withOpacity(0.2),
                              blurRadius: 2,
                              offset: const Offset(0, 2)),
                        ],
                        //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Second Page of Trade License".tr,
                                style: Get.textTheme.bodyMedium,
                                textAlign: TextAlign.start,
                              ),
                              Checkbox(
                                  value: controller.secondTrade.value,
                                  onChanged: (e) {
                                    controller.secondTrade.value = e!;
                                  })
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          controller.secondTrade.value == false
                              ? Container()
                              : GestureDetector(
                                  onTap: () {
                                    //controller.getImage(ImageSource.camera, 'nid_back');

                                    showPopup(context, 'trade');
                                  },
                                  child: controller.profileDataFromAPi.value
                                              .tradeBack ==
                                          null
                                      ? controller.userData.value
                                                  .trade_license !=
                                              null
                                          ? ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              child: Image.memory(
                                                base64Decode(
                                                  controller.userData.value
                                                      .trade_license!,
                                                ),
                                                height: Get.size.width * .3,
                                                width: Get.size.width,
                                                fit: BoxFit.cover,
                                              ),
                                            )
                                          : Stack(
                                              children: [
                                                Image.asset(
                                                  'assets/images/nid.png',
                                                  height: Get.size.width * .35,
                                                  width: Get.size.width,
                                                  color: Colors.grey,
                                                ),
                                                Positioned(
                                                    bottom: 10,
                                                    right: 80,
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          color: AppColors
                                                              .themeAppColor,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      50)),
                                                      child: const Padding(
                                                        padding:
                                                            EdgeInsets.all(8.0),
                                                        child: Icon(
                                                          Icons.camera_alt,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ))
                                              ],
                                            )
                                      : CachedNetworkImage(
                                          imageUrl:
                                              "https://shl.com.bd/uploads/nid/${controller.profileDataFromAPi.value.tradeBack}",
                                          imageBuilder:
                                              (context, imageProvider) =>
                                                  Container(
                                            height: Get.height * .3,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              image: DecorationImage(
                                                image: imageProvider,
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                          placeholder: (context, url) =>
                                              const Padding(
                                            padding: EdgeInsets.all(5.0),
                                            child: Image(
                                              image: AssetImage(
                                                  'assets/icons/user.png'),
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              const Padding(
                                            padding: EdgeInsets.all(5.0),
                                            child: Image(
                                              image: AssetImage(
                                                  'assets/icons/user.png'),
                                            ),
                                          ),
                                        ),
                                )
                        ],
                      ),
                    ),
                  ],
                ),

                //  trade licese end

                // Container(
                //   padding: EdgeInsets.only(left: 10, right: 20),
                //   margin: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(10),
                //     boxShadow: [
                //       BoxShadow(color: AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: Offset(0, 2)),
                //     ],
                //   ),
                //   child: DropdownSearch<String>(
                //     mode: Mode.MENU,
                //     showSelectedItems: true,
                //     items: controller.divisions.value.map((e) => e.divisionName!).toList(),
                //     onChanged: (input) {
                //       for (var item in controller.divisions.value) {
                //         if (item.divisionName == input) {
                //           controller.divisionId.value = item.id!.toString();
                //         }
                //       }
                //       controller.getDistrict();
                //     },
                //     selectedItem: 'Division'.tr,
                //     dropdownSearchDecoration: InputDecoration(
                //       //   hintText: "Division".tr,
                //       prefixIcon: Container(
                //         height: 20,
                //         width: 20,
                //         decoration: BoxDecoration(
                //           color: Colors.grey.withOpacity(0.3),
                //           borderRadius: BorderRadius.circular(25),
                //         ),
                //         child: Center(
                //           child: Image.asset(
                //             'assets/images/map.png',
                //             height: 20,
                //             width: 20,
                //             color: AppColors.themeAppColor,
                //           ),
                //         ),
                //       ).marginAll(5),
                //       contentPadding: EdgeInsets.all(0),
                //       focusColor: AppColors.themeAppColor,
                //       border: OutlineInputBorder(borderSide: BorderSide.none),
                //       focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                //       enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                //     ),
                //   ),
                // ),
                // Container(
                //   padding: EdgeInsets.only(left: 10, right: 20),
                //   margin: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(10),
                //     boxShadow: [
                //       BoxShadow(color: AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: Offset(0, 2)),
                //     ],
                //   ),
                //   child: DropdownSearch<String>(
                //     mode: Mode.MENU,
                //     showSelectedItems: true,
                //     items: controller.districts.value.map((e) => e.districtName!).toList(),
                //     onChanged: (input) {
                //       for (var item in controller.districts.value) {
                //         if (item.districtName == input) {
                //           controller.districtId.value = item.id!.toString();
                //         }
                //       }
                //       controller.getThana();
                //     },
                //     selectedItem: 'District'.tr,
                //     dropdownSearchDecoration: InputDecoration(
                //       //   hintText: "Division".tr,
                //       prefixIcon: Container(
                //         height: 20,
                //         width: 20,
                //         decoration: BoxDecoration(
                //           color: Colors.grey.withOpacity(0.3),
                //           borderRadius: BorderRadius.circular(25),
                //         ),
                //         child: Center(
                //           child: Image.asset(
                //             'assets/images/map.png',
                //             height: 20,
                //             width: 20,
                //             color: AppColors.themeAppColor,
                //           ),
                //         ),
                //       ).marginAll(5),
                //       contentPadding: EdgeInsets.all(0),
                //       focusColor: AppColors.themeAppColor,
                //       border: OutlineInputBorder(borderSide: BorderSide.none),
                //       focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                //       enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                //     ),
                //   ),
                // ),
                // Container(
                //   padding: EdgeInsets.only(left: 10, right: 20),
                //   margin: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(10),
                //     boxShadow: [
                //       BoxShadow(color: AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: Offset(0, 2)),
                //     ],
                //   ),
                //   child: DropdownSearch<String>(
                //     mode: Mode.MENU,
                //     showSelectedItems: true,
                //     items: controller.thanas.value.map((e) => e.upazilaName!).toList(),
                //     onChanged: (input) {
                //       for (var item in controller.thanas.value) {
                //         if (item.upazilaName == input) {
                //           controller.thanaId.value = item.id!.toString();
                //         }
                //       }
                //       controller.getUnion();
                //     },
                //     selectedItem: 'Thana'.tr,
                //     dropdownSearchDecoration: InputDecoration(
                //       //   hintText: "Division".tr,
                //       prefixIcon: Container(
                //         height: 20,
                //         width: 20,
                //         decoration: BoxDecoration(
                //           color: Colors.grey.withOpacity(0.3),
                //           borderRadius: BorderRadius.circular(25),
                //         ),
                //         child: Center(
                //           child: Image.asset(
                //             'assets/images/map.png',
                //             height: 20,
                //             width: 20,
                //             color: AppColors.themeAppColor,
                //           ),
                //         ),
                //       ).marginAll(5),
                //       contentPadding: EdgeInsets.all(0),
                //       focusColor: AppColors.themeAppColor,
                //       border: OutlineInputBorder(borderSide: BorderSide.none),
                //       focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                //       enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                //     ),
                //   ),
                // ),
                // Container(
                //   padding: EdgeInsets.only(left: 10, right: 20),
                //   margin: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(10),
                //     boxShadow: [
                //       BoxShadow(color: AppColors.themeAppColor.withOpacity(0.2), blurRadius: 2, offset: Offset(0, 2)),
                //     ],
                //   ),
                //   child: DropdownSearch<String>(
                //     mode: Mode.MENU,
                //     showSelectedItems: true,
                //     items: controller.unions.value.map((e) => e.unionName!).toList(),
                //     onChanged: (input) {
                //       for (var item in controller.unions.value) {
                //         if (item.unionName == input) {
                //           controller.unionId.value = item.id!.toString();
                //         }
                //       }
                //     },
                //     selectedItem: 'Union'.tr,
                //     dropdownSearchDecoration: InputDecoration(
                //       //   hintText: "Division".tr,
                //       prefixIcon: Container(
                //         height: 20,
                //         width: 20,
                //         decoration: BoxDecoration(
                //           color: Colors.grey.withOpacity(0.3),
                //           borderRadius: BorderRadius.circular(25),
                //         ),
                //         child: Center(
                //           child: Image.asset(
                //             'assets/images/map.png',
                //             height: 20,
                //             width: 20,
                //             color: AppColors.themeAppColor,
                //           ),
                //         ),
                //       ).marginAll(5),
                //       contentPadding: EdgeInsets.all(0),
                //       focusColor: AppColors.themeAppColor,
                //       border: OutlineInputBorder(borderSide: BorderSide.none),
                //       focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                //       enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                //     ),
                //   ),
                // ),
                // Padding(
                //   padding: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                //   child: TextFormField(
                //     keyboardType: TextInputType.text,
                //     onChanged: (input) {
                //       controller.wordNo.value = input;
                //     },
                //     validator: (input) {},
                //     obscureText: false,
                //     initialValue: '',
                //     cursorColor: AppColors.themeAppColor,
                //     decoration: InputDecoration(
                //       labelText: 'Word'.tr,
                //       labelStyle: TextStyle(
                //         color: AppColors.themeAppColor,
                //       ),
                //       floatingLabelBehavior: FloatingLabelBehavior.always,
                //       focusColor: AppColors.themeAppColor,
                //       focusedBorder: OutlineInputBorder(
                //         borderSide: const BorderSide(color: AppColors.themeAppColor, width: 2.0),
                //         borderRadius: BorderRadius.circular(10.0),
                //       ),
                //       border: OutlineInputBorder(
                //         borderRadius: const BorderRadius.all(
                //           const Radius.circular(10.0),
                //         ),
                //         borderSide: BorderSide(
                //           width: 2,
                //           // style: BorderStyle.solid,
                //           color: AppColors.themeAppColor,
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                // Padding(
                //   padding: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                //   child: TextFormField(
                //     keyboardType: TextInputType.text,
                //     onChanged: (input) {
                //       controller.permanentAddress.value = input;
                //     },
                //     validator: (input) {},
                //     obscureText: false,
                //     initialValue: '',
                //     cursorColor: AppColors.themeAppColor,
                //     decoration: InputDecoration(
                //       labelText: 'Enter Permanent Address'.tr,
                //       labelStyle: TextStyle(
                //         color: AppColors.themeAppColor,
                //       ),
                //       floatingLabelBehavior: FloatingLabelBehavior.always,
                //       focusColor: AppColors.themeAppColor,
                //       focusedBorder: OutlineInputBorder(
                //         borderSide: const BorderSide(color: AppColors.themeAppColor, width: 2.0),
                //         borderRadius: BorderRadius.circular(10.0),
                //       ),
                //       border: OutlineInputBorder(
                //         borderRadius: const BorderRadius.all(
                //           const Radius.circular(10.0),
                //         ),
                //         borderSide: BorderSide(
                //           width: 2,
                //           // style: BorderStyle.solid,
                //           color: AppColors.themeAppColor,
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                // Padding(
                //   padding: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                //   child: TextFormField(
                //     keyboardType: TextInputType.text,
                //     onChanged: (input) {
                //       controller.presentAddress.value = input;
                //     },
                //     validator: (input) {},
                //     obscureText: false,
                //     initialValue: '',
                //     cursorColor: AppColors.themeAppColor,
                //     decoration: InputDecoration(
                //       labelText: 'Enter Present Address'.tr,
                //       labelStyle: TextStyle(
                //         color: AppColors.themeAppColor,
                //       ),
                //       floatingLabelBehavior: FloatingLabelBehavior.always,
                //       focusColor: AppColors.themeAppColor,
                //       focusedBorder: OutlineInputBorder(
                //         borderSide: const BorderSide(color: AppColors.themeAppColor, width: 2.0),
                //         borderRadius: BorderRadius.circular(10.0),
                //       ),
                //       border: OutlineInputBorder(
                //         borderRadius: const BorderRadius.all(
                //           const Radius.circular(10.0),
                //         ),
                //         borderSide: BorderSide(
                //           width: 2,
                //           // style: BorderStyle.solid,
                //           color: AppColors.themeAppColor,
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                GestureDetector(
                  onTap: () {
                    controller.saveInfoo();
                  },
                  child: Container(
                    padding: EdgeInsets.only(
                        top: 10, bottom: 15, left: 20, right: 20),
                    margin: EdgeInsets.only(
                        left: 15, right: 15, top: 10, bottom: 10),
                    decoration: BoxDecoration(
                      color: AppColors.themeAppColor,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: AppColors.themeAppColor.withOpacity(0.2),
                            blurRadius: 2,
                            offset: Offset(0, 2)),
                      ],
                    ),
                    child: Center(
                        child: Text(
                      'Save Information'.tr,
                      style: TextStyle(
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    )),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          );
        } else {
          return Center(
            child: Ui.customLoader(),
          );
        }
      }),
    );
  }

  void showPicker(context, String type) {
    Get.bottomSheet(
      Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Get.theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        ),
        child: Wrap(
          children: <Widget>[
            ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text('Photo Library'.tr),
                onTap: () {
                  controller.getImage(ImageSource.gallery, type);
                  Get.back();
                }),
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: Text('Camera'.tr),
              onTap: () {
                controller.getImage(ImageSource.camera, type);
                Get.back();
              },
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
    // showModalBottomSheet(
    //     context: context,
    //     builder: (BuildContext bc) {
    //       return Container(
    //         width: double.infinity,
    //         decoration: BoxDecoration(
    //           color: Get.theme.scaffoldBackgroundColor,
    //           borderRadius: const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
    //         ),
    //         child: Wrap(
    //           children: <Widget>[
    //             ListTile(
    //                 leading: const Icon(Icons.photo_library),
    //                 title: Text('Photo Library'.tr),
    //                 onTap: () {
    //                   controller.getImage(ImageSource.gallery);
    //                   Get.back();
    //                 }),
    //             ListTile(
    //               leading: const Icon(Icons.photo_camera),
    //               title: Text('Camera'.tr),
    //               onTap: () {
    //                 controller.getImage(ImageSource.camera);
    //                 Get.back();
    //               },
    //             ),
    //           ],
    //         ),
    //       );
    //     });
  }

  showPopup(context, String type) {
    return showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
            contentPadding: EdgeInsets.zero,
            //title: Text('Select '),
            content: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Get.theme.scaffoldBackgroundColor,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30)),
              ),
              child: Wrap(
                children: <Widget>[
                  ListTile(
                      leading: const Icon(Icons.photo_library),
                      title: Text('Photo Library'.tr),
                      onTap: () {
                        controller.getImageAndroid13(ImageSource.gallery, type);
                        Get.back();
                      }),
                  ListTile(
                    leading: const Icon(Icons.photo_camera),
                    title: Text('Camera'.tr),
                    onTap: () {
                      controller.getImage(ImageSource.camera, type);
                      Get.back();
                    },
                  ),
                ],
              ),
            )
            // actions: <Widget>[

            // ],
            );
      },
    );
  }
}
