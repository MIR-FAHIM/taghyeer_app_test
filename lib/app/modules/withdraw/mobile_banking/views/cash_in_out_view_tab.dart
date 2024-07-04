// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
//
// import 'package:get/get.dart';
// import 'package:paystation/app/modules/withdraw/mobile_banking/widgets/mobile_bank_drawer.dart';
// import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
// import 'package:paystation/common/Color.dart';
// import 'package:paystation/common/ui.dart';
//
// import '../controllers/mobile_banking_controller.dart';
//
// class MobileBankingCashINOutTabView extends GetView<MobileBankingController> {
//   const MobileBankingCashINOutTabView({Key? key}) : super(key: key);
//   @override
//   Widget build(BuildContext context) {
//     Size _size = MediaQuery.of(context).size;
//     return Scaffold(
//         endDrawer: MobileBankDrawer(),
//         appBar: AppBar(
//           backgroundColor: Get.theme.primaryColor,
//           elevation: 0,
//           title: Text('Mobile Banking'.tr),
//           centerTitle: true,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back_ios),
//             onPressed: () {
//               Get.back();
//             },
//           ),
//         ),
//         body: Container(
//           width: _size.width,
//           height: _size.height,
//           // margin: EdgeInsets.all(20),
//           // decoration: Ui.getBoxDecoration(color: Colors.white),
//           child: Column(
//             children: [
//               Container(
//                 height: 60,
//                 width: _size.width * .25,
//                 child: Row(
//                   children: [
//                     CircleAvatar(
//                         radius: 12, child: Icon(Icons.arrow_upward)),
//                     Text(
//                       'Money Out'.tr,
//                       style: const TextStyle(
//                         // color: AppColors.primaryColor,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         // shadows: [
//                         //   Shadow(
//                         //       color: Colors.black.withOpacity(0.4),
//                         //       offset: Offset(2, 2),
//                         //       blurRadius: 1),
//                         // ]
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 width: _size.width,
//                 height: _size.height,
//                 child: SingleChildScrollView(
//                   child: Obx(() {
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10.0, vertical: 15),
//                       child: Container(
//                         height: _size.height,
//                         width: _size.width,
//                         color: Colors.white,
//                         child: controller.paymentTypesMFS.isEmpty
//                             ? Ui.customLoader()
//                             : GridView.count(
//                             physics:
//                             const NeverScrollableScrollPhysics(),
//                             primary: false,
//                             shrinkWrap: true,
//                             crossAxisCount: 1,
//                             crossAxisSpacing: 18.0,
//                             mainAxisSpacing: 8.0,
//                             childAspectRatio: 4.0,
//                             children: List.generate(
//                                 controller.paymentTypesMFS
//                                     .where((p) =>
//                                 p.name == "Nagad" ||
//                                     p.name == "Bkash")
//                                     .length, (index) {
//                               var data = controller.paymentTypesMFS
//                                   .where((p) =>
//                               p.name == "Nagad" ||
//                                   p.name == "Bkash")
//                                   .toList()[index];
//                               return GestureDetector(
//                                 onTap: () {
//                                   controller.imageUrl.value = data.logo!;
//                                   controller.gateWay.value = data.id!.toString();
//                                   Get.toNamed(
//                                       Routes.MBANKINGNUMAMOUNT);
//                                 },
//                                 child: AnimationConfiguration
//                                     .staggeredGrid(
//                                   position: index,
//                                   duration: const Duration(
//                                       milliseconds: 475),
//                                   columnCount: 1,
//                                   child: SlideAnimation(
//                                     horizontalOffset: 50.0,
//                                     child: FadeInAnimation(
//                                       child: Container(
//                                         width: _size.width,
//                                         height: _size.height * .02,
//                                         decoration:
//                                         Ui.getBoxDecoration(
//                                           color: Colors.white,
//                                           radius: 5,
//                                         ),
//                                         child: Center(
//                                           child: Row(
//                                             mainAxisAlignment:
//                                             MainAxisAlignment
//                                                 .spaceBetween,
//                                             children: [
//                                               Container(
//                                                 child: Row(
//                                                   children: [
//                                                     const SizedBox(
//                                                       width: 15,
//                                                     ),
//
//                                                     Container(
//                                                       height: 80,
//                                                       width: 80,
//                                                       decoration:
//                                                       BoxDecoration(
//                                                         borderRadius:
//                                                         BorderRadius
//                                                             .circular(
//                                                             30),
//                                                       ),
//                                                       child:
//                                                       ClipRRect(
//                                                         borderRadius:
//                                                         BorderRadius
//                                                             .circular(
//                                                             30),
//                                                         child:
//                                                         CachedNetworkImage(
//                                                           imageUrl: data
//                                                               .logo!,
//                                                           imageBuilder:
//                                                               (context,
//                                                               imageProvider) =>
//                                                               Container(
//                                                                 decoration:
//                                                                 BoxDecoration(
//                                                                   image:
//                                                                   DecorationImage(
//                                                                     image:
//                                                                     imageProvider,
//                                                                     fit: BoxFit
//                                                                         .fill,
//                                                                   ),
//                                                                 ),
//                                                               ),
//                                                           placeholder:
//                                                               (context,
//                                                               url) =>
//                                                           const Padding(
//                                                             padding:
//                                                             EdgeInsets.all(
//                                                                 5.0),
//                                                             child:
//                                                             Image(
//                                                               image: AssetImage(
//                                                                   'assets/images/default_image.png'),
//                                                             ),
//                                                           ),
//                                                           errorWidget: (context,
//                                                               url,
//                                                               error) =>
//                                                           const Padding(
//                                                             padding:
//                                                             EdgeInsets.all(
//                                                                 5.0),
//                                                             child:
//                                                             Image(
//                                                               image: AssetImage(
//                                                                   'assets/images/default_image.png'),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     const SizedBox(
//                                                       width: 15,
//                                                     ),
//                                                     Text(
//                                                       data.name!,
//                                                       style: TextStyle(
//                                                           fontWeight:
//                                                           FontWeight
//                                                               .bold),
//                                                     ),
//
//                                                     const SizedBox(
//                                                       width: 15,
//                                                     ),
//
//                                                     // Text(
//                                                     //   Get.find<AuthService>()
//                                                     //           .currentUser
//                                                     //           .value
//                                                     //           .mobileNumber ??
//                                                     //       '',
//                                                     //   style: TextStyle(
//                                                     //     fontSize: 12,
//                                                     //     color: Colors.black,
//                                                     //   ),
//                                                     // ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             })),
//                       ),
//                     );
//                   }),
//                 ),
//               ),
//             ],
//           ),
//         ));
//   }
// }
