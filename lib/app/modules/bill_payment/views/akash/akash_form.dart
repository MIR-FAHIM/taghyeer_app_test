import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/modules/bill_payment/controllers/bill_form_controller.dart';
import 'package:paystation/app/modules/bill_payment/controllers/bill_payment_controller.dart';
import 'package:paystation/app/modules/bill_payment/views/akash/controller/controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/text_field_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/location_service.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';

class AkashFormView extends GetView<AkashBillPaymentController> {
  BillFormController billpayController = Get.put(BillFormController());
  @override
  Widget build(BuildContext context) {
    final _size = Get.size;
    String subs_id = "";
    String amount ="";





    return Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,
            centerTitle: true,
            title: Text("Akash Payment"),
            elevation: 0,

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
        body: Obx(() {
          return GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              child: Container(
                width: _size.width,
                height: _size.height,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // SizedBox(
                    //   height: 10,
                    // ),
                    // Padding(
                    //   padding: const EdgeInsets.all(8.0),
                    //   child: Text(
                    //     _title,
                    //     style: TextStyle(
                    //       fontSize: 18,
                    //       color: AppColors.themeAppColor,
                    //     ),
                    //   ),
                    // ),
                    SizedBox(
                      height: 10,
                    ),

                    TextFieldWidget(
                      // keyboardType: numberFormatSymbols,
                      labelText: "Subcription ID".tr,
                      hintText: "id".tr,
                      onChanged: (value) {
                        subs_id = value;
                      },



                      // onSaved: (input) =>
                      // controller.currentUser.value.email = input,
                      // validator: (input) => !input!.contains('@') ? "Should be a valid email".tr : null,
                      keyboardType: TextInputType.number,
                      iconData: null,
                      imageData: 'assets/bill/account.png',
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    TextFieldWidget(
                      // keyboardType: numberFormatSymbols,
                      labelText: "Amount".tr,
                      hintText: "Enter Amount".tr,
                      onChanged: (value) {
                          amount = value;
                      },


                      // onSaved: (input) =>
                      // controller.currentUser.value.email = input,
                      // validator: (input) => !input!.contains('@') ? "Should be a valid email".tr : null,
                      keyboardType: TextInputType.number,
                      iconData: null,
                      imageData: 'assets/bill/account.png',
                    ),
                    billpayController.isChecked.value == true
                        ? TextFieldWidget(
                      // keyboardType: numberFormatSymbols,
                      labelText: "Reference Name".tr,
                      hintText: "Enter Reference Name".tr,
                      onChanged: (value) {
                        billpayController.refName.value = value;
                      },

                      // keyboardType: TextInputType.,
                      iconData: null,
                      imageData: 'assets/bill/Rosid.png',
                    )
                        : Container(),
                    SizedBox(
                      height: 20,
                    ),
                    BlockButtonWidget(
                      onPressed: () {
controller.akashPayment(subs_id, amount);
                      },
                      color: AppColors.themeAppColor,
                      text: Text(
                        "PAY BILL".tr,
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ).paddingSymmetric(vertical: 10, horizontal: 20),
                  ],
                ),
              ),
            ),
          );
        }));
  }

  Future<Map<dynamic, dynamic>> getBillDetail(String billNumber, dynamic isBillSave, String refName) async {
    print(billNumber);
    print(isBillSave);
    print(refName);

    var billSave = isBillSave.toString();
    Map data = {
      'bill_no': billNumber,
      'is_bill_save': billSave,
      'bill_save_nick_name': refName,
    };

    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {
      'token': token,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };
    // var headers = {'token': 'IMBkVG1UFCE8VABPg5TI14yY44StEfWqF341OAlh'};

    var url = '${ApiClient.v3baseUrl}/billpay/fetch/nesco-postpaid';

    // var body = json.encode(data);

    var response = await http.post(Uri.parse(url), headers: headers, body: data);
    var resp = json.decode(response.body);
    print('Bill Detail : $resp');
    return resp;
  }
}
