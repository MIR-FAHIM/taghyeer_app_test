import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/modules/bill_payment/controllers/bill_form_controller.dart';
import 'package:paystation/app/modules/bill_payment/controllers/bill_payment_controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/text_field_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/location_service.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';

class DescoPostpaidFormView extends GetView {
  BillFormController billpayController = Get.put(BillFormController());
  BillPaymentController billpaymentController = Get.put(BillPaymentController());

  @override
  Widget build(BuildContext context) {
    final _size = Get.size;
    var _title = Get.arguments['title'] ?? '';
    var _images = Get.arguments['images'] ?? '';
    var _bill_no = Get.arguments['bill_no'] ?? '';

    print(_bill_no);

    var bill_number = '';
    return Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,
            centerTitle: true,
            title: Text(_title),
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
                    Container(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(
                              height: 40,
                              width: 50,
                              image: NetworkImage(_images == null
                                  ? "https://shl.com.bd/uploads/billers/dwasa.png"
                                  : _images),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(_title),
                          ],
                        ),
                      ),
                    ),
                    TextFieldWidget(
                      // keyboardType: numberFormatSymbols,
                      labelText: "Bill No".tr,
                      hintText: "Enter Bill No".tr,
                      onChanged: (value) {
                        bill_number = value;
                      },
                      initialValue: _bill_no,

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
                    _bill_no == ''
                        ? Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: billpayController.isChecked.value,
                                  onChanged: (value) {
                                    billpayController.isChecked.value = value!;
                                  },
                                ),
                                Flexible(
                                  child: Text(
                                    'Save the account for future payment'.tr,
                                    maxLines: 2,
                                    softWrap: true,
                                    overflow: TextOverflow.clip,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Container(),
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
                        // Get.to(DescoPostpaidBillView());

                        var result;
                        var data;
                        var bill_ref;
                        var datas;
                        var Bill_No =
                            bill_number == '' ? _bill_no : bill_number;
                        print('bill numer:  $Bill_No');
                        var res = getBillDetail(
                            Bill_No,
                            billpayController.isChecked.value,
                            billpayController.refName.value);
                        Ui.customLoaderDialog();
                        res.then((value) => {
                              Get.back(),
                              result = value['result'],
                              print("hle bro+++++++ ${value['result']}"),
                              if (value['result'] == 'success')
                                {
                                  billpaymentController.billPaymentChargePreview(

                                    bill_payment_id:value['bill_ref']['bill_payment_id'],

                                    bill_refer_id: value['bill_ref']['bill_refer_id'],
                                  ),
                                  data = value['data'],
                                  bill_ref = value['bill_ref'],
                                  // Ui.SuccessSnackBar(message: value['result']),
                                  // print(data['bllr_accno']),
                                  datas = {
                                    "title": _title,
                                    "images": _images,
                                    "bill_payment_id":
                                        bill_ref['bill_payment_id'],
                                    "bill_refer_id": bill_ref['bill_refer_id'],
                                    "bll_no": data['bill_no'],
                                    "bllr_accno": data['biller_acc_no'],
                                    "bll_mobno": data['biller_mobile'],
                                    "bll_dt_frm": data['bill_from'],
                                    "bll_dt_to": data['bill_to'],
                                    "bll_dt_due": data['bill_due_date'],
                                    "bll_amnt": data['bill_amount'],
                                    "bll_vat": data['bill_vat'],
                                    "bll_late_fee": data['bill_late_fee'],
                                    "ekpay_fee": data['ekpay_fee'],
                                    "is_bill_paid": data['is_bill_paid'],
                                    "bll_amnt_ttl": data['bill_total_amount'],
                                  },
                                  Get.toNamed(Routes.Desco_Postpaid_Billview,
                                      arguments: datas)
                                }
                              else {
                                Get.showSnackbar(Ui.ErrorSnackBar(
                                    message: value['message'],
                                    title: 'error'.tr))
                              }

                            });
                      },
                      color: AppColors.themeAppColor,
                      text: Text(
                        "SHOW BILL".tr,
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

  Future<Map<dynamic, dynamic>> getNescoBillDetail(
      String billNumber, dynamic isBillSave, String refName) async {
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
      'token': Get.find<AuthService>().currentUser.value.token!,
      'X-Device-IMEI': Get.find<LocationService>().imei.value
    };
    // var headers = {'token': 'IMBkVG1UFCE8VABPg5TI14yY44StEfWqF341OAlh'};

    var url = '${ApiClient.v3baseUrl}/billpay/fetch/nesco-postpaid';

    // var body = json.encode(data);

    var response =
        await http.post(Uri.parse(url), headers: headers, body: data);
    var resp = json.decode(response.body);
    print('Bill Detail : $resp');
    return resp;
  }

  Future<Map<dynamic, dynamic>> getBillDetail(
      String billNumber, dynamic isBillSave, String refName) async {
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

    var url = '${ApiClient.v3baseUrl}/billpay/fetch/desco-postpaid';

    // var body = json.encode(data);

    var response =
        await http.post(Uri.parse(url), headers: headers, body: data);
    var resp = json.decode(response.body);
    print('Bill Detail : $resp');
    return resp;
  }
}
