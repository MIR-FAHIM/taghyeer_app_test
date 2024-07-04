import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/add_balance/controllers/add_balance_controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/text_field_widget.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/Color.dart';

class AddBalanceFormView extends GetView<AddbalanceController> {
  @override
  Widget build(BuildContext context) {
    var _name = Get.arguments['name'];
    var _images = Get.arguments['images'];
    var _code = Get.arguments['code'];
    // var _name = controller.mfsName.value;
    // var _images = controller.mfsLogo.value;

    controller.gateway.value = _code;
    final _size = Get.size;
    return Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,
            centerTitle: true,
            title: Text(_name + " - Add Balance".tr),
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
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Container(
            // width: _size.width,
            height: _size.height,
            child: SingleChildScrollView(
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  // Center(
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(8.0),
                  //     child: Text(
                  //       _name,
                  //       style: TextStyle(
                  //         fontSize: 18,
                  //         color: AppColors.themeAppColor,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: CachedNetworkImage(
                        imageUrl: _images,
                        imageBuilder: (context, imageProvider) => Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: imageProvider,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        placeholder: (context, url) => Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Image(
                            image: AssetImage('assets/images/default_image.png'),
                          ),
                        ),
                        errorWidget: (context, url, error) => Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Image(
                            image: AssetImage('assets/images/default_image.png'),
                          ),
                        ),
                      ),
                    ),
                  ),

                  TextFieldWidget(
                    keyboardType: TextInputType.number,
                    labelText: "Partial Amount".tr,
                    hintText: "Enter Partial Amount".tr,
                    onChanged: (input) {
                      controller.amount.value = input;
                    },
                    // onSaved: (input) =>
                    // controller.currentUser.value.email = input,
                    // validator: (input) => !input!.contains('@') ? "Should be a valid email".tr : null,
                    iconData: null,
                    imageData: 'assets/icons/price.png',
                  ),

                  TextFieldWidget(
                    labelText: "Mobile No".tr,
                    hintText: "Enter Mobile No.".tr,
                    readOnly: true,
                    initialValue: Get.find<AuthService>().currentUser.value.mobileNumber ?? '',
                    // onSaved: (input) =>
                    // controller.currentUser.value.email = input,
                    // validator: (input) => !input!.contains('@') ? "Should be a valid email".tr : null,
                    iconData: CupertinoIcons.device_phone_portrait,
                  ),
                  // Container(
                  //   child: CheckBoxWidget(
                  //     title: 'Save the account'.tr,
                  //   ),
                  // ),
                  SizedBox(
                    height: 20,
                  ),
                  BlockButtonWidget(
                    onPressed: () {
                      print(_code);
                      controller.getAddPaymentUrl();
                    },
                    color: AppColors.themeAppColor,
                    text: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: Text(
                        "Add Your Balance".tr,
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ).paddingSymmetric(vertical: 10, horizontal: 20),
                ],
              ),
            ),
          ),
        ));
  }
}
