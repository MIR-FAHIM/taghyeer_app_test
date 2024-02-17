import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/bank_information/controllers/bank_information_controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/common/ui.dart';

class ChangeMobileBankingInfo extends GetView<BankInformationController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: MainDrawerWidget(),
      appBar: PreferredSize(
        preferredSize: const Size(65, 65),
        child: AppBar(
          backgroundColor: const Color(0xFF652981),
          centerTitle: true,
          title: Text('Bank Information'.tr),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () => Get.back(),
          ),
          elevation: 0,
          actions: [
            IconButton(
                onPressed: () {},
                icon: const Icon(
                  CupertinoIcons.bell,
                  color: Colors.white70,
                )),
            // IconButton(
            //     onPressed: () => {Scaffold.of(context).openEndDrawer()},
            //     icon: Icon(
            //       Icons.menu,
            //       color: Colors.white70,
            //     )),
          ],
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Card(
                elevation: 2,
                child: Container(
                  height: _size.width * .35,
                  width: _size.width,
                  child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mobile Number'.tr,
                            style: const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding:
                                 EdgeInsets.only(left: 25.0, top: 5),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: _size.width * .6,
                                      child: TextFormField(
                                        keyboardType: TextInputType.phone,
                                        controller:
                                        controller.accountNoController,
                                        autofocus: true,
                                        maxLength: 11,
                                        validator: (input) => input!.length < 11
                                            ? 'Please provide valid phone number'
                                            : null,
                                        style: const TextStyle(
                                          fontSize: 20.0,
                                          color: Color(0xFF652981),
                                        ),
                                        obscureText: false,
                                        textAlign: TextAlign.start,
                                        cursorColor: const Color(0xFF652981),
                                        decoration:  InputDecoration(
                                          hintText: Get.arguments[0].accNo,
                                          hintStyle: TextStyle(
                                            fontSize: 20,
                                            color: Colors.grey,
                                          ),
                                          focusColor: Color(0xFF652981),
                                          border: OutlineInputBorder(
                                              borderSide: BorderSide.none),
                                          focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide.none),
                                          enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide.none),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Padding(
                              //     padding: const EdgeInsets.only(right: 15.0),
                              //     child: controller.simOperatorLogo.value != ''
                              //         ? GestureDetector(
                              //       onTap: () {
                              //         showOperatorLogo(context);
                              //       },
                              //       child: Stack(
                              //         children: [
                              //           Container(
                              //             decoration: BoxDecoration(
                              //               color: Colors.grey.shade100,
                              //               borderRadius: BorderRadius.circular(50),
                              //             ),
                              //             child: Padding(
                              //               padding: const EdgeInsets.all(8.0),
                              //               child: Image.asset(
                              //                 controller.simOperatorLogo.value,
                              //                 height: 35,
                              //                 width: 35,
                              //               ),
                              //             ),
                              //           ),
                              //           Positioned(
                              //             top: 0,
                              //             right: 0,
                              //             child: Container(
                              //               height: 15,
                              //               width: 15,
                              //               decoration: BoxDecoration(
                              //                 color: Color(0xFF652981),
                              //                 shape: BoxShape.circle,
                              //               ),
                              //               child: Center(
                              //                 child: Icon(
                              //                   Icons.edit,
                              //                   size: 10,
                              //                   color: Colors.white,
                              //                 ),
                              //               ),
                              //             ),
                              //           ),
                              //         ],
                              //       ),
                              //     )
                              //         : Text('')),
                            ],
                          ),
                        ],
                      )),
                ),
              ),
            ),
            BlockButtonWidget(
              onPressed: () {
                if (controller.accountNoController.text.length == 11) {
                  controller.editBankDetails(Get.arguments[0].id.toString());
                } else {
                  Get.showSnackbar(Ui.ErrorSnackBar(
                      message: 'Please Enter 11 digit mobile No.'.tr,
                      title: 'Error'.tr));
                }
              },
              color: const Color(0xFF652981),
              text: Text(
                "Next".tr,
                style: Get.textTheme.headline6!
                    .merge(const TextStyle(color: Colors.white)),
              ),
            ).paddingSymmetric(vertical: 10, horizontal: 20),
          ],
        ),
      ),
    );
  }

  buildSuccessDialog() {
    return Get.defaultDialog(
        title: '',
        titlePadding: const EdgeInsets.only(left: 20, right: 20),
        contentPadding: const EdgeInsets.all(10),
        radius: 8,
        content: Container(
          width: Get.size.width,
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: Text(
              'Bank info success'.tr,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF652981),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {},
            child: Container(
              decoration: Ui.getBoxDecoration(
                  color: const Color(0xFF652981), radius: 8),
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 8.0, right: 8, top: 5, bottom: 5),
                child: Center(
                  child: Text(
                    'Okay'.tr,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          )
        ]);
  }
}
