import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/modules/bill_payment/views/Water/khulna_wasa_form_view.dart';
import 'package:paystation/app/modules/bill_payment/views/Water/rajshahi_wasa_form_view.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';

class WaterBillerList extends GetView {
  final _size = Get.size;
  final _id = Get.arguments['id'];
  final _title = Get.arguments['title'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          backgroundColor: Color(0xFF652981),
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
      body: FutureBuilder(
          future: getBillerList(_id),
          builder: (ctx, snapshot) {
            if (snapshot.hasData) {
              final datas = snapshot.data as Map;
              var billerList = datas['data'];
              // print(billerList[1]['bill_code']);
              return SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    Column(
                      children: List.generate(billerList.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            print('WaterBillerList.build');
                            var data = {
                              "title": billerList[index]['name'],
                              "images": billerList[index]['image'],
                              "bill_no": '',
                            };
                            if (billerList[index]['bill_code'] == 'dhaka_wasa') {
                              Get.toNamed(Routes.Dhaka_Wasa_From_View, arguments: data);
                            } else if (billerList[index]['bill_code'] == 'khulna_wasa') {
                              Get.to(KhulnaWasaFormView(), arguments: data);
                            } else if (billerList[index]['bill_code'] == 'rajshahi_wasa') {
                              Get.to(RajshahiWasaFormView(), arguments: data);
                            } else {
                              Get.showSnackbar(Ui.notificationSnackBar(message: 'We will add this feature soon.', title: 'Coming Soon'));
                            }
                            // Get.toNamed(Routes.Desco_Postpaid_List_View);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: _size.width,
                              decoration: Ui.getBoxDecoration(
                                color: Colors.white,
                                radius: 5,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Image.network(
                                        billerList[index]['image'],
                                        height: 50,
                                        width: 50,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        billerList[index]['name'],
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.start,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              );
            } else
              return Center(
                child: CircularProgressIndicator(),
              );
          }),
    );
  }

  Future<Map<dynamic, dynamic>> getBillerList(int id) async {
    print(id);
    Map data = {
      'type_id': id.toString(),
    };
    String token = Get.find<AuthService>().currentUser.value.token!;

    // var headers = {'token': 'IMBkVG1UFCE8VABPg5TI14yY44StEfWqF341OAlh'};

    var headers = {'token': token};

    // var url =
    //     'http://103.219.160.235:8989/paystation/public/api/appapi/billpay/biller-list';

    var url = '${ApiClient.baseUrl}api/appapi/billpay/biller-list';

    // var body = json.encode(data);

    var response = await http.post(Uri.parse(url), headers: headers, body: data);
    var resp = json.decode(response.body);
    print('Bill List : $resp');
    return resp;
  }
}
