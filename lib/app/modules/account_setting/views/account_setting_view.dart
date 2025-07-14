import 'dart:convert';
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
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
        return RefreshIndicator(
            color: AppColors.themeAppColor,
            onRefresh: () async {
              controller.getAccountData();
            },
            child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SizedBox(
                  height: Get.height * 2.3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      controller.kycStatus.value != 2
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 15, horizontal: 20),
                                  child: Text(
                                    "contact-us-for-verify".tr,
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                controller.hotline.value.phone == null
                                    ? Container()
                                    : Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            // Phone Section
                                            _buildContactCard(
                                              label: controller
                                                  .hotline.value.phone!,
                                              icon: 'assets/hotline/call.png',
                                              onTap: () {
                                                launch(
                                                    "tel://${controller.hotline.value.phone!}");
                                              },
                                              isPhone: true,
                                            ),

                                            // Email Section
                                            _buildContactCard(
                                              label: controller
                                                  .hotline.value.email!,
                                              icon: 'assets/hotline/mail.png',
                                              onTap: () {
                                                launch(
                                                    'mailto:${controller.hotline.value.email!}?subject=&body=');
                                              },
                                              isPhone: false,
                                            ),
                                          ],
                                        ),
                                      ),
                              ],
                            )
                          : Container(),

                      Column(
                        children: [
                          // Section with smooth background color
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white, // Smooth background color
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 5,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Store Name

                                _buildInfo(
                                  label: "Store Name",
                                  icon: Icon(Icons.store,
                                      color: AppColors.primaryColor),
                                  data: controller.profileDataFromAPi.value
                                          .outlet_name ??
                                      'NO DATA',
                                ),
 _buildInfo(
                                  label: "Account ID",
                                  icon: Icon(Icons.store,
                                      color: AppColors.primaryColor),
                                  data: Get.find<AuthService>().currentUser.value.customerCode ?? "No Data",
                                ),

                                _buildInfo(
                                  label: "Merchant Name",
                                  icon: Icon(Icons.perm_identity,
                                      color: AppColors.primaryColor),
                                  data: controller.profileDataFromAPi.value
                                          .customerName ??
                                      'NO DATA',
                                ),

                                _buildInfo(
                                  label: "Email",
                                  icon: Icon(Icons.email,
                                      color: AppColors.primaryColor),
                                  data: controller
                                          .profileDataFromAPi.value.email ??
                                      'NO DATA',
                                ),

                                _buildInfo(
                                  label: "NID",
                                  icon: Icon(Icons.credit_card,
                                      color: AppColors.primaryColor),
                                  data:
                                      controller.profileDataFromAPi.value.nid ??
                                          'NO DATA',
                                ),

                                _buildInfo(
                                  label: "Trade",
                                  icon: Icon(Icons.business,
                                      color: AppColors.primaryColor),
                                  data: controller.profileDataFromAPi.value
                                          .tradeLicenseNum ??
                                      'NO DATA',
                                ),
                                _buildInfo(
                                  label: "Trade Expiry",
                                  icon: Icon(Icons.date_range,
                                      color: AppColors.primaryColor),
                                  data: controller.profileDataFromAPi.value
                                          .tradeExpireDate ??
                                      'NO DATA',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      //   trade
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
                            Text(
                              "add-trade-image-front".tr,
                              style: TextStyle(
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),

                            controller.profileDataFromAPi.value.tradeFront ==
                                    null
                                ? controller.userData.value.trade_license !=
                                        null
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
                                          InkWell(
                                            onTap: () {
                                              showPopup(context, 'trade_front');
                                            },
                                            child: Image.asset(
                                              'assets/images/nid.png',
                                              height: Get.size.width * .35,
                                              width: Get.size.width,
                                              color: Colors.grey,
                                            ),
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
                                : InkWell(
                                    onTap: () {
                                      showPopup(context, 'trade_front');
                                    },
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          "https://shl.com.bd/uploads/tradeimages/${controller.profileDataFromAPi.value.tradeFront}",
                                      imageBuilder: (context, imageProvider) =>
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
                                  "second-page-of-trd".tr,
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
                            if (controller.secondTrade.value == true)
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
                                        color: AppColors.themeAppColor
                                            .withOpacity(0.2),
                                        blurRadius: 2,
                                        offset: const Offset(0, 2)),
                                  ],
                                  //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    controller.profileDataFromAPi.value
                                                .tradeBack ==
                                            null
                                        ? controller.userData.value
                                                    .trade_license2 !=
                                                null
                                            ? ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                child: Image.memory(
                                                  base64Decode(
                                                    controller.userData.value
                                                        .trade_license2!,
                                                  ),
                                                  height: Get.size.width * .3,
                                                  width: Get.size.width,
                                                  fit: BoxFit.cover,
                                                ),
                                              )
                                            : Stack(
                                                children: [
                                                  InkWell(
                                                    onTap: () {
                                                      showPopup(context,
                                                          'trade_back');
                                                    },
                                                    child: Image.asset(
                                                      'assets/images/nid.png',
                                                      height:
                                                          Get.size.width * .35,
                                                      width: Get.size.width,
                                                      color: Colors.grey,
                                                    ),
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
                                                              EdgeInsets.all(
                                                                  8.0),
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
                                                "https://shl.com.bd/uploads/tradeimages/${controller.profileDataFromAPi.value.tradeBack}",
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
                                            errorWidget:
                                                (context, url, error) =>
                                                    const Padding(
                                              padding: EdgeInsets.all(5.0),
                                              child: Image(
                                                image: AssetImage(
                                                    'assets/icons/user.png'),
                                              ),
                                            ),
                                          )
                                  ],
                                ),
                              ),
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
                            Text(
                              "add-shop-image".tr,
                              style: Get.textTheme.bodyMedium,
                              textAlign: TextAlign.start,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                //controller.getImage(ImageSource.camera, 'nid_back');

                                showPicker(context, 'org_image');
                              },
                              child: controller
                                          .profileDataFromAPi.value.orgImage ==
                                      null
                                  ? controller.userData.value.org_image != null
                                      ? ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          child: Image.memory(
                                            base64Decode(
                                              controller
                                                  .userData.value.org_image!,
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
                                                          BorderRadius.circular(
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
                                          "https://shl.com.bd/uploads/userimages/${controller.profileDataFromAPi.value.orgImage}",
                                      imageBuilder: (context, imageProvider) =>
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

                      // GestureDetector(
                      //   onTap: () {
                      //     controller.saveInfoo();
                      //   },
                      //   child: Container(
                      //     padding: EdgeInsets.only(
                      //         top: 10, bottom: 15, left: 20, right: 20),
                      //     margin: EdgeInsets.only(
                      //         left: 15, right: 15, top: 10, bottom: 10),
                      //     decoration: BoxDecoration(
                      //       color: AppColors.themeAppColor,
                      //       borderRadius: BorderRadius.circular(10),
                      //       boxShadow: [
                      //         BoxShadow(
                      //             color:
                      //                 AppColors.themeAppColor.withOpacity(0.2),
                      //             blurRadius: 2,
                      //             offset: Offset(0, 2)),
                      //       ],
                      //     ),
                      //     child: Center(
                      //         child: Text(
                      //       'Save Information'.tr,
                      //       style: TextStyle(
                      //         color: Colors.white,
                      //       ),
                      //       textAlign: TextAlign.center,
                      //     )),
                      //   ),
                      // ),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                )));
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

  Widget _buildInfo({
    required String label,
    required Icon icon,
    required String data,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          icon,
          SizedBox(width: 10),
          SizedBox(width: Get.width * .3, child: Text(label)),
          SizedBox(width: 10),
          Text(
            data ?? "No Data",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard({
    required String label,
    required String icon,
    required VoidCallback onTap,
    required bool isPhone,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: AppColors.themeAppColor.withOpacity(0.2),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isPhone ? Colors.blue : Colors.green,
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Image.asset(
                  icon,
                  height: 12,
                  width: 12,
                  color: isPhone ? Colors.blue : Colors.green,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
