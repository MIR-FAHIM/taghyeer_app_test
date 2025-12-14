import 'package:expandable/expandable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:paystation/app/modules/home/controllers/home_controller.dart';
import 'package:paystation/app/modules/settings/controllers/language_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'drawer_link_widget.dart';

class MainDrawerWidget extends GetWidget<HomeController> {
  final _size = Get.size;
  final userdata = GetStorage();
  @override
  Widget build(BuildContext context) {
    return Drawer(

      child:  controller.getFeaturePermissionOnCustomerModel.value.data  == null ?
          ListView(
            children: [
              DrawerHeader(
                  child: Center(
                    child: SizedBox(
                      height: Get.size.width * .15,
                      width: Get.size.width * .5,
                      child: new SvgPicture.asset(
                        'assets/white.svg',
                        color: AppColors.primaryColor,
                        height: 50.0,
                        width: 150.0,
                        allowDrawingOutsideViewBox: true,
                      ),
                    ),
                  )),
              DrawerLinkWidget(
                icon: 'assets/drawer/1.png',
                text: "Sign Out".tr,
                onTap: (e) {
                  Get.find<AuthService>().logOutApi(true);
                },
              )
            ],
          )

          :ListView(
        children: [
          DrawerHeader(
              child: Center(
            child: SizedBox(
              height: Get.size.width * .15,
              width: Get.size.width * .5,
              child: new SvgPicture.asset(
                'assets/white.svg',
                color: AppColors.primaryColor,
                height: 50.0,
                width: 150.0,
                allowDrawingOutsideViewBox: true,
              ),
            ),
          )),
          // Obx(() {
          //   return Padding(
          //     padding: const EdgeInsets.symmetric(horizontal: 20.0),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         Container(
          //           width: _size.width * .25,
          //           height: _size.width * .09,
          //           decoration: Ui.getBoxDecoration(
          //             color: Get.find<LanguageController>().locale.value == 'bn_BD' ? AppColors.themeAppColor : Colors.white,
          //             radius: 5,
          //           ),
          //           child: Padding(
          //             padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
          //             child: Center(
          //               child: Text(
          //                 'বাংলা',
          //                 style: TextStyle(color: Get.find<LanguageController>().locale.value == 'bn_BD' ? Colors.white : AppColors.themeAppColor),
          //               ),
          //             ),
          //           ),
          //         ),
          //         Container(
          //           child: FlutterSwitch(
          //             width: 60.0,
          //             height: 35.0,
          //             valueFontSize: 25.0,
          //             toggleSize: 25.0,
          //             value: Get.find<HomeController>().status.value,
          //             borderRadius: 30.0,
          //             padding: 8.0,
          //             activeColor: AppColors.themeAppColor,
          //             showOnOff: false,
          //             onToggle: (val) {
          //               Get.find<HomeController>().status.value = val;
          //               if (Get.find<HomeController>().status.value == true) {
          //                 Get.find<LanguageController>().updateLocale('en_US');
          //               } else {
          //                 Get.find<LanguageController>().updateLocale('bn_BD');
          //               }
          //             },
          //           ),
          //         ),
          //         GestureDetector(
          //           onTap: () {
          //             Get.find<LanguageController>().updateLocale('en_US');
          //           },
          //           child: Container(
          //             width: _size.width * .25,
          //             height: _size.width * .09,
          //             decoration: Ui.getBoxDecoration(
          //               color: Get.find<LanguageController>().locale.value == 'en_US' ? AppColors.themeAppColor : Colors.white,
          //               radius: 5,
          //             ),
          //             child: Padding(
          //               padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
          //               child: Center(
          //                 child: Text(
          //                   'English'.tr,
          //                   style: TextStyle(color: Get.find<LanguageController>().locale.value == 'en_US' ? Colors.white : AppColors.themeAppColor),
          //                 ),
          //               ),
          //             ),
          //           ),
          //         ),
          //       ],
          //     ),
          //   );
          // }),

          InkWell(
            onTap: () {
              print(Get.find<LanguageController>().locale.value == 'en_US');
              if (GetStorage().read<String>('language') == 'en_US') {
                Get.find<LanguageController>().updateLocale('bn_BD');
              } else {
                Get.find<LanguageController>().updateLocale('en_US');
              }
            },
            child: Padding(
                padding: const EdgeInsets.only(
                    top: 5, bottom: 5, left: 20, right: 10),
                child: Container(
                  width: _size.width,
                  height: 50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Container(
                          child: Row(
                            children: [
                              Image(
                                color: AppColors.themeAppColor,
                                image: AssetImage('assets/drawer/language.png'),
                                height: 25,
                                width: 25,
                              ),
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 12),
                                width: 1,
                                height: 28,
                                color: Get.theme.dividerColor.withOpacity(0.2),
                              ),
                              Expanded(
                                child: Text('Language Change'.tr,
                                    style: Get.textTheme.bodyMedium!
                                        .merge(TextStyle(fontSize: 16))),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: 25,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            width: 1,
                            color: AppColors.themeAppColor,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            GetStorage().read<String>('language') == 'en_US'
                                ? 'বাংলা'
                                : 'English',
                            style: TextStyle(
                              color: AppColors.themeAppColor,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )),
          ),
          DrawerLinkWidget(
            icon: 'assets/drawer/7.png',
            text: "Profile".tr,
            onTap: (e) {
              Get.toNamed(Routes.ACCOUNT_SETTING);
            },
          ),
          DrawerLinkWidget(
            icon: 'assets/drawer/6.png',
            text: "Change Password".tr,
            onTap: (e) {
              Get.toNamed(Routes.CHANGE_PASSWORD);
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ExpandablePanel(
              collapsed: const SizedBox(
                height: 10,
              ),
              header: DrawerLinkWidget(
                icon: 'assets/drawer/3.png',
                text: "Account".tr,
                // id: 0,
                onTap: (e) async {},
              ),
              expanded: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawerLinkWidget(
                      icon: 'assets/drawer/5.png',
                      text: "Bank Information".tr,
                      onTap: (e) {
                        Get.toNamed(Routes.BANK_INFORMATION);
                      },
                    ),
                    // SizedBox(
                    //   height: 10,
                    // ),
                    DrawerLinkWidget(
                      icon: 'assets/drawer/4.png',
                      text: "Withdraw money".tr,
                      onTap: (e) {
                        if (Get.find<HomeController>()
                                .getFeaturePermissionOnCustomerModel
                                .value
                                .data!
                                .allowSales ==
                            0) {
                          Get.showSnackbar(Ui.ErrorSnackBar(
                              message: "You are not allowed for now.",
                              title: 'Error'.tr));
                        } else {
                          Get.toNamed(Routes.WITHDRAW);
                        }
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    DrawerLinkWidget(
                      icon: 'assets/drawer/4.png',
                      text: "Change Account".tr,
                      onTap: (e) {
                        Get.toNamed(Routes.CHANGEACCOUNT);
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),

                    controller.getFeaturePermissionOnCustomerModel.value.data!
                                .allowBeneficiary! ==
                            0
                        ? Container()
                        : DrawerLinkWidget(
                            icon: 'assets/drawer/4.png',
                            text: "Benificiary".tr,
                            onTap: (e) {
                              Get.toNamed(Routes.BENIFICIARY_TAB);
                            },
                          ),
                    SizedBox(
                      height: 10,
                    ),
                    controller.getFeaturePermissionOnCustomerModel.value.data!
                                .allowRTN ==
                            0
                        ? Container()
                        : DrawerLinkWidget(
                            icon: 'assets/drawer/4.png',
                            text: "RTN".tr,
                            onTap: (e) {
                              Get.toNamed(Routes.RTN_MERCHANT);
                            },
                          ),
                  ],
                ),
              ),
            ),
          ),

          DrawerLinkWidget(
            icon: 'assets/drawer/3.png',
            text: "Report".tr,
            onTap: (e) {
              Get.toNamed(Routes.DAILY_REPORT);
            },
          ),
          DrawerLinkWidget(
            icon: 'assets/drawer/3.png',
            text: "Gateway Payment History".tr,
            onTap: (e) {
              Get.toNamed(Routes.PGW_HISTORY);
            },
          ),
          DrawerLinkWidget(
            icon: 'assets/drawer/2.png',
            text: "Hotline".tr,
            onTap: (e) {
              Get.toNamed(Routes.HOTLINE);
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ExpandablePanel(
              collapsed: const SizedBox(
                height: 10,
              ),
              header: DrawerLinkWidget(
                icon: 'assets/drawer/term_condition.png',
                text: "Check Policy".tr,
                // id: 0,
                onTap: (e) async {},
              ),
              expanded: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawerLinkWidget(
                      icon: 'assets/drawer/term_condition.png',
                      text: "Terms and Conditions".tr,
                      onTap: (e) {
                        Get.toNamed(Routes.TERMCONDITION);
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    DrawerLinkWidget(
                      icon: 'assets/drawer/term_condition.png',
                      text: "Payment Policy".tr,
                      onTap: (e) {
                        launchURL();
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    DrawerLinkWidget(
                      icon: 'assets/drawer/term_condition.png',
                      text: "Version:67",
                      onTap: (e) {},
                    ),
                  ],
                ),
              ),
            ),
          ),

          DrawerLinkWidget(
            icon: 'assets/drawer/1.png',
            text: "Sign Out".tr,
            onTap: (e) {
              Get.find<AuthService>().logOutApi(true);
            },
          ),
          SizedBox(
            height: 5,
          ),
        ],
      ),
    );
  }
}

launchURL() async {
  final String googleMapslocationUrl =
      "https://www.paystation.com.bd/terms-and-conditions.php";
  final String encodedURl = Uri.encodeFull(googleMapslocationUrl);
  if (await canLaunch(encodedURl)) {
    await launch(encodedURl);
  } else {
    print('Could not launch $encodedURl');
    throw 'Could not launch $encodedURl';
  }
}
