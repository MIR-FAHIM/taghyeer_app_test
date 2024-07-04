import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/bank_information/controllers/bank_information_controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/modules/withdraw/widgets/withdraw_drawer.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/withdraw_controller.dart';

class ChangeAccountView extends GetView<WithdrawController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: WithdrawDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size(65, 65),
        child: AppBar(
          backgroundColor:  AppColors.themeAppColor,
          centerTitle: true,
          title: Text('Change Account'.tr),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () => Get.back(),
          ),
          elevation: 0,
          actions: [
            IconButton(
                onPressed: () {
                  Get.toNamed(Routes.Notification_View);
                },
                icon: const Icon(
                  CupertinoIcons.bell,
                  color: Colors.white70,
                )),
            Builder(
              builder: (context) => // Ensure Scaffold is in context
              IconButton(
                  onPressed: () => {Scaffold.of(context).openEndDrawer()},
                  icon: const Icon(
                    Icons.menu,
                    color: Colors.white70,
                  )),
            )
          ],
        ),
      ),
      // body: Obx(() {
      //   return SingleChildScrollView(
      //     scrollDirection: Axis.vertical,
      //     child: Column(
      //       crossAxisAlignment: CrossAxisAlignment.stretch,
      //       children: [
      //         controller.bodyWidget[controller.bodyPageIndex.value],
      //         controller.bodyPageIndex.value < 2
      //             ? BlockButtonWidget(
      //                 onPressed: () {
      //                   if (controller.bodyPageIndex.value < 2) {
      //                     controller.bodyPageIndex.value++;
      //                   }
      //                 },
      //                 color: AppColors.themeAppColor,
      //                 text: Text(
      //                   "Next".tr,
      //                   style: Get.textTheme.headline6!.merge(TextStyle(color: Colors.white)),
      //                 ),
      //               ).paddingSymmetric(vertical: 10, horizontal: 10)
      //             : Wrap(),
      //       ],
      //     ),
      //   );
      // })

      body: Obx(() {
        if (controller.userBankInformation.isNotEmpty) {
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: List.generate(controller.userBankInformation.length, (index) {
                return GestureDetector(
                  onTap: () {
                    controller.selectedBankInfo.value = controller.userBankInformation[index];
                    if(controller.selectedBankInfo.value.bankType == 2){
                      Get.toNamed(Routes.CHANGE_MOBILE_BANK_INFORMATION, arguments: [controller.selectedBankInfo.value] );
                    } else {
                      Get.toNamed(Routes.CHANGE_BANK_INFORMATION,arguments: [controller.selectedBankInfo.value]);
                    }

                  },
                  child: ListTile(
                    leading: Container(
                      height: 70,
                      width: 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: CachedNetworkImage(
                          imageUrl: 'https://shl.com.bd/public/uploads/bank-logo/${controller.userBankInformation[index].logo_name!}',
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
                              image: AssetImage('assets/images/bank.png'),
                            ),
                          ),
                          errorWidget: (context, url, error) => const Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Image(
                              image: AssetImage('assets/images/bank.png'),
                            ),
                          ),
                        ),
                      ),
                    ),
                    title: Text(controller.userBankInformation[index].bankName!),
                    subtitle: Text('A/C: ${controller.userBankInformation[index].accNo!}'),
                    trailing: Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      child: InkWell(
                        onTap: (){
                          Get.put(BankInformationController());
                             Get.find<BankInformationController>().deleteBankDetails(controller.userBankInformation[index].id.toString());
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.redAccent.withOpacity(.6),
                            borderRadius: BorderRadius.all(Radius.circular(10))
                          ),
                          height: Get.height*.1,
                          width: Get.width*.2,

                          child: Center(child: Text("Remove", style: TextStyle(color: Colors.white),)),
                        ),
                      ),
                    ),
                    // trailing: Image(
                    //   image: AssetImage('assets/city.jpeg'),
                    // ),
                  ),
                );
              }),
            ),
          );
        } else {
          return  Center(child: Ui.noDataFound());
        }
      }),
    );
  }
}
