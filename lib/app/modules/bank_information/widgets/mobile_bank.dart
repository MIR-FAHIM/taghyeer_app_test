import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/icon_model.dart';
import 'package:paystation/app/modules/bank_information/controllers/bank_information_controller.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class MobileBankingWidget extends GetWidget<BankInformationController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
          child: Column(
        children: [
          SizedBox(
            height: Get.height * .1,
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  controller.mobileBank.value = mobileBank[0].title!;
                  controller.selectedBankId.value = '62';
                },
                child: AnimationConfiguration.staggeredGrid(
                  position: 0,
                  duration: const Duration(milliseconds: 475),
                  columnCount: 1,
                  child: SlideAnimation(
                    horizontalOffset: 50.0,
                    child: FadeInAnimation(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 15, bottom: 10, top: 10),
                        child: Container(
                          width: _size.width * .24,
                          height: 100,
                          decoration: Ui.getBoxDecoration(
                              radius: 10, color: Colors.white),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Image(
                                      image: AssetImage(mobileBank[0].image!),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  controller.mobileBank.value ==
                                          mobileBank[0].title
                                      ? Positioned(
                                          top: 10,
                                          right: 10,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: AppColors.themeAppColor,
                                            ),
                                            child: Center(
                                              child: Icon(
                                                Icons.done,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        )
                                      : Wrap()
                                ],
                              )),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  controller.mobileBank.value = mobileBank[1].title!;
                  controller.selectedBankId.value = '63';
                },
                child: AnimationConfiguration.staggeredGrid(
                  position: 1,
                  duration: const Duration(milliseconds: 475),
                  columnCount: 2,
                  child: SlideAnimation(
                    horizontalOffset: 50.0,
                    child: FadeInAnimation(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 15, bottom: 10, top: 10),
                        child: Container(
                          width: _size.width * .24,
                          height: 100,
                          decoration: Ui.getBoxDecoration(
                              radius: 10, color: Colors.white),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Image(
                                      image: AssetImage(mobileBank[1].image!),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  controller.mobileBank.value ==
                                          mobileBank[1].title
                                      ? Positioned(
                                          top: 10,
                                          right: 10,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: AppColors.themeAppColor,
                                            ),
                                            child: Center(
                                              child: Icon(
                                                Icons.done,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        )
                                      : Wrap()
                                ],
                              )),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              //inactive
              GestureDetector(
                onTap: () {
                  Get.showSnackbar(Ui.ErrorSnackBar(
                      message: "Upcoming....", title: 'Error'.tr));
                  // controller.mobileBank.value = mobileBank[2].title!;
                  // controller.selectedBankId.value = '63';
                },
                child: AnimationConfiguration.staggeredGrid(
                  position: 1,
                  duration: const Duration(milliseconds: 475),
                  columnCount: 2,
                  child: SlideAnimation(
                    horizontalOffset: 50.0,
                    child: FadeInAnimation(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 15, bottom: 10, top: 10),
                        child: Container(
                          width: _size.width * .24,
                          height: 100,
                          decoration: Ui.getBoxDecoration(
                              radius: 10, color: Colors.white),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Image(
                                      image: AssetImage(mobileBank[2].image!),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  controller.mobileBank.value ==
                                          mobileBank[2].title
                                      ? Positioned(
                                          top: 10,
                                          right: 10,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: AppColors.themeAppColor,
                                            ),
                                            child: Center(
                                              child: Icon(
                                                Icons.done,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        )
                                      : Wrap()
                                ],
                              )),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              //inactive

              GestureDetector(
                onTap: () {
                  Get.showSnackbar(Ui.ErrorSnackBar(
                      message: "Upcoming....", title: 'Error'.tr));
                  // controller.mobileBank.value = mobileBank[3].title!;
                  // controller.selectedBankId.value = '62';
                },
                child: AnimationConfiguration.staggeredGrid(
                  position: 0,
                  duration: const Duration(milliseconds: 475),
                  columnCount: 1,
                  child: SlideAnimation(
                    horizontalOffset: 50.0,
                    child: FadeInAnimation(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 15, bottom: 10, top: 10),
                        child: Container(
                          width: _size.width * .24,
                          height: 100,
                          decoration: Ui.getBoxDecoration(
                              radius: 10, color: Colors.white),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Image(
                                      image: AssetImage(mobileBank[3].image!),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  controller.mobileBank.value ==
                                          mobileBank[3].title
                                      ? Positioned(
                                          top: 10,
                                          right: 10,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: AppColors.themeAppColor,
                                            ),
                                            child: Center(
                                              child: Icon(
                                                Icons.done,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        )
                                      : Wrap()
                                ],
                              )),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // GestureDetector(
              //   onTap: () {
              //     Get.showSnackbar(Ui.ErrorSnackBar(
              //         message: "Upcoming....", title: 'Error'.tr));
              //     // controller.mobileBank.value = mobileBank[4].title!;
              //     // controller.selectedBankId.value = '63';
              //   },
              //   child: AnimationConfiguration.staggeredGrid(
              //     position: 1,
              //     duration: const Duration(milliseconds: 475),
              //     columnCount: 2,
              //     child: SlideAnimation(
              //       horizontalOffset: 50.0,
              //       child: FadeInAnimation(
              //         child: Padding(
              //           padding: const EdgeInsets.only(
              //               left: 15.0, right: 15, bottom: 10, top: 10),
              //           child: Container(
              //             width: _size.width * .24,
              //             height: 100,
              //             decoration: Ui.getBoxDecoration(
              //                 radius: 10, color: Colors.white),
              //             child: ClipRRect(
              //                 borderRadius: BorderRadius.circular(10),
              //                 child: Stack(
              //                   children: [
              //                     Center(
              //                       child: Image(
              //                         image: AssetImage(mobileBank[4].image!),
              //                         fit: BoxFit.cover,
              //                       ),
              //                     ),
              //                     controller.mobileBank.value ==
              //                             mobileBank[4].title
              //                         ? Positioned(
              //                             top: 10,
              //                             right: 10,
              //                             child: Container(
              //                               decoration: BoxDecoration(
              //                                 borderRadius:
              //                                     BorderRadius.circular(20),
              //                                 color: AppColors.themeAppColor,
              //                               ),
              //                               child: Center(
              //                                 child: Icon(
              //                                   Icons.done,
              //                                   color: Colors.white,
              //                                 ),
              //                               ),
              //                             ),
              //                           )
              //                         : Wrap()
              //                   ],
              //                 )),
              //           ),
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ],
      ));
    });
  }
}
