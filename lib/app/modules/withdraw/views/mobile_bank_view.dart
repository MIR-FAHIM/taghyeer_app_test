import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'package:get/get.dart';

import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/withdraw_controller.dart';

class MobileBankView extends GetView<WithdrawController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: MainDrawerWidget(),
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          centerTitle: true,
          title: Text('Withdraw'.tr),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () => Get.back(),
          ),
          elevation: 0,
          actions: [
            IconButton(
                onPressed: () {},
                icon: Icon(
                  CupertinoIcons.bell,
                  color: Colors.white70,
                )),
            IconButton(
                onPressed: () => {Scaffold.of(context).openEndDrawer()},
                icon: Icon(
                  Icons.menu,
                  color: Colors.white70,
                )),
          ],
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Container(
            height: Get.height*.14,
            padding: EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
            margin: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                    color: AppColors.themeAppColor.withOpacity(0.2),
                    blurRadius: 2,
                    offset: Offset(0, 2)),
              ],
              //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Mobile Banking".tr,
                  style: Get.textTheme.bodyMedium,
                  textAlign: TextAlign.start,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: Get.size.width * .6,

                      child: Text(controller.selectedBankInfo.value.bankName!),
                    ),
                    Container(
                      height: 60,
                      width: 60,
                      decoration:
                      BoxDecoration(
                        borderRadius:
                        BorderRadius
                            .circular(
                            30),
                      ),
                      child:
                      ClipRRect(
                        borderRadius:
                        BorderRadius
                            .circular(
                            30),
                        child:
                        Container(
                          height: Get.height*.02,
                          width: Get.width*.05,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: CachedNetworkImage(
                              imageUrl: 'https://shl.com.bd/public/uploads/bank-logo/${controller.selectedBankInfo.value.logo_name}',

                              imageBuilder: (context, imageProvider) => Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: imageProvider,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              placeholder: (context, url) => const Padding(
                                padding: EdgeInsets.all(5.0),
                                child: Image(
                                  image: AssetImage('assets/images/transaction.png'),
                                ),
                              ),
                              errorWidget: (context, url, error) => const Padding(
                                padding: EdgeInsets.all(5.0),
                                child: Image(
                                  image: AssetImage('assets/images/transaction.png'),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          // Container(
          //   height: 80,
          //   padding: EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
          //   margin: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     borderRadius: BorderRadius.circular(10),
          //     boxShadow: [
          //       BoxShadow(
          //           color: AppColors.themeAppColor.withOpacity(0.2),
          //           blurRadius: 2,
          //           offset: Offset(0, 2)),
          //     ],
          //     //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
          //   ),
          //   child: Column(
          //     crossAxisAlignment: CrossAxisAlignment.stretch,
          //     children: [
          //       Text(
          //         "Mobile Banking Name".tr,
          //         style: Get.textTheme.bodyMedium,
          //         textAlign: TextAlign.start,
          //       ),
          //       SizedBox(
          //         height: 10,
          //       ),
          //       Container(
          //         width: Get.size.width * .7,
          //         child: Text('Name'),
          //       )
          //     ],
          //   ),
          // ),
          Container(
            height: 80,
            padding: EdgeInsets.only(top: 10, bottom: 14, left: 20, right: 20),
            margin: EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                    color: AppColors.themeAppColor.withOpacity(0.2),
                    blurRadius: 2,
                    offset: Offset(0, 2)),
              ],
              //   border: Border.all(color: Get.theme.focusColor.withOpacity(0.05))
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Mobile Banking No.".tr,
                  style: Get.textTheme.bodyMedium,
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  width: Get.size.width * .7,
                  child: Text(controller.selectedBankInfo.value.accNo!),
                )
              ],
            ),
          ),
          //     Container(
          //       width: _size.width,
          //       height: _size.height,
          //       child: SingleChildScrollView(
          //         child: Obx(() {
          //           return Padding(
          //             padding: const EdgeInsets.symmetric(
          //                 horizontal: 10.0, vertical: 15),
          //             child: Container(
          //               height: _size.height,
          //               width: _size.width,
          //               color: Colors.white,
          //               child: controller.paymentTypesMFS.isEmpty
          //                   ? Ui.customLoader()
          //                   : GridView.count(
          //                   physics:
          //                   const NeverScrollableScrollPhysics(),
          //                   primary: false,
          //                   shrinkWrap: true,
          //                   crossAxisCount: 1,
          //                   crossAxisSpacing: 18.0,
          //                   mainAxisSpacing: 8.0,
          //                   childAspectRatio: 4.0,
          //                   children: List.generate(
          //                       controller.paymentTypesMFS
          //                           .where((p) =>
          //                       p.name == "Nagad" ||
          //                           p.name == "Bkash")
          //                           .length, (index) {
          //                     var data = controller.paymentTypesMFS
          //                         .where((p) =>
          //                     p.name == "Nagad" ||
          //                         p.name == "Bkash")
          //                         .toList()[index];
          //                     return GestureDetector(
          //                       onTap: () {
          //                         controller.imageUrl.value = data.logo!;
          //                         controller.gateWay.value = data.id!.toString();
          //                         Get.toNamed(
          //                             Routes.WITHDRAW_AMOUNT);
          //                       },
          //                       child: AnimationConfiguration
          //                           .staggeredGrid(
          //                         position: index,
          //                         duration: const Duration(
          //                             milliseconds: 475),
          //                         columnCount: 1,
          //                         child: SlideAnimation(
          //                           horizontalOffset: 50.0,
          //                           child: FadeInAnimation(
          //                             child: Container(
          //                               width: _size.width,
          //                               height: _size.height * .02,
          //                               decoration:
          //                               Ui.getBoxDecoration(
          //                                 color: Colors.white,
          //                                 radius: 5,
          //                               ),
          //                               child: Center(
          //                                 child: Row(
          //                                   mainAxisAlignment:
          //                                   MainAxisAlignment
          //                                       .spaceBetween,
          //                                   children: [
          //                                     Container(
          //                                       child: Row(
          //                                         children: [
          //                                           const SizedBox(
          //                                             width: 15,
          //                                           ),
          //
          //                                           Container(
          //                                             height: 80,
          //                                             width: 80,
          //                                             decoration:
          //                                             BoxDecoration(
          //                                               borderRadius:
          //                                               BorderRadius
          //                                                   .circular(
          //                                                   30),
          //                                             ),
          //                                             child:
          //                                             ClipRRect(
          //                                               borderRadius:
          //                                               BorderRadius
          //                                                   .circular(
          //                                                   30),
          //                                               child:
          //                                               CachedNetworkImage(
          //                                                 imageUrl: data
          //                                                     .logo!,
          //                                                 imageBuilder:
          //                                                     (context,
          //                                                     imageProvider) =>
          //                                                     Container(
          //                                                       decoration:
          //                                                       BoxDecoration(
          //                                                         image:
          //                                                         DecorationImage(
          //                                                           image:
          //                                                           imageProvider,
          //                                                           fit: BoxFit
          //                                                               .fill,
          //                                                         ),
          //                                                       ),
          //                                                     ),
          //                                                 placeholder:
          //                                                     (context,
          //                                                     url) =>
          //                                                 const Padding(
          //                                                   padding:
          //                                                   EdgeInsets.all(
          //                                                       5.0),
          //                                                   child:
          //                                                   Image(
          //                                                     image: AssetImage(
          //                                                         'assets/images/default_image.png'),
          //                                                   ),
          //                                                 ),
          //                                                 errorWidget: (context,
          //                                                     url,
          //                                                     error) =>
          //                                                 const Padding(
          //                                                   padding:
          //                                                   EdgeInsets.all(
          //                                                       5.0),
          //                                                   child:
          //                                                   Image(
          //                                                     image: AssetImage(
          //                                                         'assets/images/default_image.png'),
          //                                                   ),
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                           ),
          //                                           const SizedBox(
          //                                             width: 15,
          //                                           ),
          //                                           Text(
          //                                             data.name!,
          //                                             style: TextStyle(
          //                                                 fontWeight:
          //                                                 FontWeight
          //                                                     .bold),
          //                                           ),
          //
          //                                           const SizedBox(
          //                                             width: 15,
          //                                           ),
          //
          //                                           // Text(
          //                                           //   Get.find<AuthService>()
          //                                           //           .currentUser
          //                                           //           .value
          //                                           //           .mobileNumber ??
          //                                           //       '',
          //                                           //   style: TextStyle(
          //                                           //     fontSize: 12,
          //                                           //     color: Colors.black,
          //                                           //   ),
          //                                           // ),
          //                                         ],
          //                                       ),
          //                                     ),
          //                                   ],
          //                                 ),
          //                               ),
          //                             ),
          //                           ),
          //                         ),
          //                       ),
          //                     );
          //                   })),
          //             ),
          //           );
          //         }),
          //       ),
          //     ),
          BlockButtonWidget(
            onPressed: () {
              Get.toNamed(Routes.WITHDRAW_AMOUNT);
            },
            color: AppColors.themeAppColor,
            text: Text(
              "Next".tr,
              style: Get.textTheme.bodyMedium!
                  .merge(TextStyle(color: Colors.white)),
            ),
          ).paddingSymmetric(vertical: 10, horizontal: 20),
        ]),
      ),
    );
  }
}
