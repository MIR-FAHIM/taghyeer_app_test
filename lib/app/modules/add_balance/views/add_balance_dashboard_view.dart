import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/add_balance/widgets/addbalance_drawer.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/add_balance_controller.dart';

class AddBalanceDashBoardView extends GetView<AddbalanceController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: AddBalanceDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size(65, 65),
        child: AppBar(
          backgroundColor:  AppColors.themeAppColor,
          centerTitle: true,
          title: Text('Add Balance'.tr),
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.arrow_back_ios),
          ),
          // actions: [
          //   IconButton(
          //       onPressed: () {},
          //       icon: Icon(
          //         CupertinoIcons.bell,
          //         color: Colors.white70,
          //       )),
          // ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(() {
              if (controller.dailyReportLoaded.isTrue) {
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: _size.height,
                    width: _size.width,
                    color: Colors.white,
                    child: GridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        primary: false,
                        shrinkWrap: true,
                        crossAxisCount: 1,
                        crossAxisSpacing: 18.0,
                        mainAxisSpacing: 8.0,
                        childAspectRatio: 4.0,
                        children: List.generate(controller.paymentTypes.length, (index) {
                          return GestureDetector(
                            onTap: () {
                              var datas = {
                                "name": controller.paymentTypes[index].name!,
                                "images": controller.paymentTypes[index].logo!,
                                "code": controller.paymentTypes[index].code!,
                              };
                              Get.toNamed(Routes.Add_Balance_Form_View, arguments: datas);
                            },
                            child: AnimationConfiguration.staggeredGrid(
                              position: index,
                              duration: const Duration(milliseconds: 475),
                              columnCount: 1,
                              child: SlideAnimation(
                                horizontalOffset: 50.0,
                                child: FadeInAnimation(
                                  child: Container(
                                    width: _size.width,
                                    decoration: Ui.getBoxDecoration(
                                      color: Colors.white,
                                      radius: 5,
                                    ),
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            child: Row(
                                              children: [
                                                const SizedBox(
                                                  width: 15,
                                                ),

                                                Container(
                                                  height: 50,
                                                  width: 50,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(30),
                                                  ),
                                                  child: ClipRRect(
                                                    borderRadius: BorderRadius.circular(30),
                                                    child: CachedNetworkImage(
                                                      imageUrl: controller.paymentTypes[index].logo!,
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
                                                          image: AssetImage('assets/images/default_image.png'),
                                                        ),
                                                      ),
                                                      errorWidget: (context, url, error) => const Padding(
                                                        padding: EdgeInsets.all(5.0),
                                                        child: Image(
                                                          image: AssetImage('assets/images/default_image.png'),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),

                                                const SizedBox(
                                                  width: 15,
                                                ),
                                                Text(
                                                  controller.paymentTypes[index].name!,
                                                  style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryColor),
                                                ),
                                                // Text(
                                                //   Get.find<AuthService>()
                                                //           .currentUser
                                                //           .value
                                                //           .mobileNumber ??
                                                //       '',
                                                //   style: TextStyle(
                                                //     fontSize: 12,
                                                //     color: Colors.black,
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                              padding: const EdgeInsets.only(right: 10),
                                              child: Text(
                                                controller.paymentTypes[index].charge! + "% Charge",
                                                style: TextStyle(color: AppColors.homeTextColor3, fontSize: 12, fontWeight: FontWeight.bold),
                                              ))
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        })),
                  ),
                );
              } else {
                return Container(
                  height: _size.height,
                  width: _size.width,
                  child: Center(
                    child: Ui.customLoader(),
                  ),
                );
              }
            })
          ],
        ),
      ),
    );
  }
}

class bodyItem extends StatelessWidget {
  const bodyItem({
    Key? key,
    required Size size,
  })  : _size = size,
        super(key: key);

  final Size _size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _size.width,
      decoration: Ui.getBoxDecoration(
        color: Colors.white,
        radius: 0,
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 8, right: 8, top: 12, bottom: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              child: Row(
                children: [
                  const SizedBox(
                    width: 15,
                  ),
                  Image.asset(
                    'assets/images/Group.png',
                    height: 45,
                    width: 45,
                    color: AppColors.themeAppColor,
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Text(
                    'OTF',
                    style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryColor),
                  ),
                ],
              ),
            ),
            const Padding(
                padding: EdgeInsets.only(right: 10),
                child: Text(
                  'TK0.00',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ))
          ],
        ),
      ),
    );
  }
}
