import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/Color.dart';


class PaymentHistoryView extends StatefulWidget {
  @override
  State<PaymentHistoryView> createState() => _PaymentHistoryViewState();
}

class _PaymentHistoryViewState extends State<PaymentHistoryView> {
  final _size = Get.size;

  TextEditingController searchController = TextEditingController();

  // Future<Map<String, dynamic>> getPaymentHistory(String searchValue) async {
  //   var url =
  //       'http://103.219.160.235:8989/paystation/public/api/appapi/payment-collection-history';
  //   String token = Get.find<AuthService>().currentUser.value.token!;
  //   print(token);
  //   Map data = {"searchvalue": searchValue};
  //   Map res01;
  //   var response =
  //       await http.post(Uri.parse(url), headers: {'token': token}, body: data);
  //   var resp = json.decode(response.body);
  //   // setState(() {});

  //   return resp;
  // }

  getPaymentHistory(String searchValue) async {
    Map resp = {};
    var url = 'https://shl.com.bd/api/appapi/payment-collection-history';
    String token = Get.find<AuthService>().currentUser.value.token!;
    print(token);
    Map data = {"searchvalue": searchValue};
    print(searchValue);
    var response = await http.post(Uri.parse(url), headers: {'token': token}, body: data);
    resp = json.decode(response.body);

    print('_PaymentHistoryViewState.getPaymentHistory:${resp}');
  }

  @override
  Widget build(BuildContext context) {
    String searchValue = "";

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          backgroundColor:  AppColors.themeAppColor,
          title: Text('Transaction History'.tr),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    elevation: 5,
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.15,
                      width: _size.width,
                      child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Enter Mobile No/ Transaction ID'.tr,
                                style: const TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 35.0, top: 5),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/user.png',
                                          height: 50,
                                          width: 50,
                                          color:  AppColors.themeAppColor,
                                        ),
                                        SizedBox(
                                          width: _size.width * .4,
                                          child: TextFormField(
                                            keyboardType: TextInputType.phone,
                                            controller: searchController,
                                            onChanged: (input) {
                                              searchValue = input;
                                            },
                                            validator: (input) => input!.length < 11 ? 'Please provide valid phone number'.tr : null,
                                            style:  TextStyle(
                                              fontSize: 20.0,
                                              color: AppColors.themeAppColor,
                                            ),
                                            obscureText: false,
                                            textAlign: TextAlign.start,
                                            cursorColor:  AppColors.themeAppColor,
                                            decoration:  InputDecoration(
                                              hintText: '01xxxxxxxxx',
                                              hintStyle: TextStyle(
                                                fontSize: 20,
                                                color: Colors.grey,
                                              ),
                                              focusColor: AppColors.themeAppColor,
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                              focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                                              enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Center(
                                    child: IconButton(
                                      onPressed: () {
                                        getPaymentHistory(searchController.text);
                                      },
                                      icon:  Icon(
                                        Icons.arrow_forward,
                                        size: 30,
                                        color: AppColors.themeAppColor,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ],
                          )),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  child: Column(children: [
                    FutureBuilder(
                        future: getPaymentHistory(searchValue),
                        builder: (ctx, snapshot) {
                          if (snapshot.hasData) {
                            var paymentData = snapshot.data as Map;

                            var paymentDetail = paymentData['data'];

                            return SizedBox(
                              width: _size.width,
                              height: MediaQuery.of(context).size.height * 0.85,
                              child: ListView.builder(
                                  itemCount: paymentDetail.length,
                                  itemBuilder: (context, index) {
                                    print(paymentDetail[index]['cust_name']);

                                    return Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Card(
                                        elevation: 5,
                                        child: SizedBox(
                                          // height: _size.width * .2,
                                          width: _size.width,
                                          child: Padding(
                                            padding: const EdgeInsets.all(5.0),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 3,
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          color: Colors.grey.shade100,
                                                          borderRadius: BorderRadius.circular(50),
                                                        ),
                                                        child: Padding(
                                                          padding: const EdgeInsets.all(8.0),
                                                          child: Image.asset(
                                                            'assets/images/user.png',
                                                            height: 35,
                                                            width: 35,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 10,
                                                      ),
                                                      SizedBox(
                                                        width: _size.width * .50,
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text(
                                                              paymentDetail[index]['cust_name'],
                                                              style:  TextStyle(
                                                                fontSize: 16,
                                                                color: AppColors.themeAppColor,
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              height: 5,
                                                            ),
                                                            // Text(
                                                            //   DateFormat.yMMMd().format(
                                                            //           DateTime.parse(controller
                                                            //               .transactionReport[
                                                            //                   index]
                                                            //               .trxTime
                                                            //               .toString())) +
                                                            //       ' ' +
                                                            //       DateFormat.jm().format(
                                                            //           DateTime.parse(controller
                                                            //               .transactionReport[
                                                            //                   index]
                                                            //               .trxTime
                                                            //               .toString())),
                                                            //   style: TextStyle(
                                                            //     fontSize: 12,
                                                            //   ),
                                                            // ),
                                                            Text(
                                                              DateFormat.yMMMd().format(DateTime.parse(paymentDetail[index]['trx_time'])) +
                                                                  ' ' +
                                                                  DateFormat.jm().format(DateTime.parse(paymentDetail[index]['trx_time'])),
                                                              style: const TextStyle(
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              height: 5,
                                                            ),
                                                            Text(
                                                              "Phone : " + paymentDetail[index]['cust_phone'],
                                                              style: const TextStyle(
                                                                fontSize: 11,
                                                              ),
                                                              maxLines: 1,
                                                              textAlign: TextAlign.justify,
                                                            ),
                                                            const SizedBox(
                                                              height: 5,
                                                            ),
                                                            Text(
                                                              "Invoice No : " + paymentDetail[index]['invoice_number'],
                                                              style: const TextStyle(
                                                                fontSize: 11,
                                                              ),
                                                              maxLines: 1,
                                                              textAlign: TextAlign.justify,
                                                            ),
                                                            const SizedBox(
                                                              height: 5,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    children: [
                                                      Text(
                                                        paymentDetail[index]['payment_method'],
                                                        style: const TextStyle(
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        height: 5,
                                                      ),
                                                      Text(
                                                        paymentDetail[index]['amount'],
                                                        style:  TextStyle(
                                                          fontSize: 18,
                                                          color: AppColors.themeAppColor,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                            );
                          } else {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                        })
                  ]),
                )
              ],
            )));
  }
}
