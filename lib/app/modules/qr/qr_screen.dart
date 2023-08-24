import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/operator_model.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/modules/qr/controllers/qr_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/helper.dart';
import 'package:paystation/common/ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../bill_payment/widgets/billpay_card_widget.dart';




class QRView extends GetView<QRController> {
  const QRView({Key? key}) : super(key: key);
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
          title: Text('QR Code'.tr),
          automaticallyImplyLeading: false,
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
            IconButton(
                onPressed: () => {Scaffold.of(context).openEndDrawer()},
                icon: const Icon(
                  Icons.menu,
                  color: Colors.white70,
                )),
          ],
        ),
      ),
      body:  SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            height: MediaQuery.of(context).size.height  ,
            width: MediaQuery.of(context).size.width ,
            child:   WebView(
              zoomEnabled: true,
              initialUrl: "https://shl.com.bd/customer/qrcode/${Get.find<AuthService>().currentUser.value.customerCode}",
              javascriptMode: JavascriptMode.unrestricted,
              onWebViewCreated: (WebViewController webViewController) async {
              //  controller.webcontroller.complete(webViewController);
              },
              onPageStarted: (String string) async {},
              onPageFinished: (finish) {
                print(finish);

              //  controller.isLoaded.value = true;
              },
              onWebResourceError: (error) {
                print(error.description);
              },
            ),
          ),
        )

    );
  }
  // Column(
  // mainAxisAlignment: MainAxisAlignment.center,
  // crossAxisAlignment: CrossAxisAlignment.center,
  // children: [
  // SizedBox(height: 20,),
  // Text("QR কোড স্ক্যান করে পেমেন্ট করুন ", style: TextStyle(
  // fontSize: 16,
  // fontWeight: FontWeight.bold,
  // color: Get.theme.primaryColor
  // ),),
  // Container(
  // height: MediaQuery.of(context).size.height * .5,
  // width: MediaQuery.of(context).size.width * .94,
  //
  // decoration: BoxDecoration(
  // image: DecorationImage(
  // image: AssetImage('assets/images/qr.png'),
  // fit: BoxFit.fill,
  // ),
  // ),
  // ),
  // Text("Shop Name",
  // style: TextStyle(
  // fontSize: 16,
  // fontWeight: FontWeight.bold,
  // color: Colors.black54
  // ),),
  // //  Get.find<AuthService>().currentUser.value.outletName ?? '',
  // Text(Get.find<AuthService>().currentUser.value.customerCode ?? '',
  // style: TextStyle(
  // fontSize: 18,
  // fontWeight: FontWeight.bold,
  // color: Colors.black
  // ),),
  // SizedBox(height: 20,),
  //
  // Container(
  // height: 200,
  // width: MediaQuery.of(context).size.width ,
  // decoration: BoxDecoration(
  // color: Colors.grey.shade100,
  // borderRadius: BorderRadius.circular(20),
  // ),
  // child: Padding(
  // padding: const EdgeInsets.all(8.0),
  // child:  GridView.builder(
  // gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
  // // crossAxisCount: 2,
  // maxCrossAxisExtent: 80,
  // mainAxisSpacing: 5,
  // crossAxisSpacing: 5,
  // childAspectRatio: 1,
  // ),
  // itemCount: paymentlogos.length,
  // // itemCount: 3,
  // itemBuilder: (BuildContext ctx, index) {
  // return GestureDetector(
  // // onTap: billPayment[index].press,
  // onTap: () {
  //
  // },
  // child: AnimationConfiguration.staggeredGrid(
  // position: 1,
  // duration: const Duration(milliseconds: 475),
  // columnCount: 3,
  // child: SlideAnimation(
  // horizontalOffset: 50.0,
  // child: FadeInAnimation(
  // child: BillpayCardWidget(
  // width: 30,
  // aspectRetio: 1,
  // stringImage: paymentlogos[index].logo,
  // // allpadding: 0.0,
  // // name: billPayment[index].title!.tr,
  // // image: billPayment[index].image,
  // allpadding: 0.0,
  // name: paymentlogos[index].name,
  // ),
  // ),
  // ),
  // ),
  // );
  // })
  //
  // ),
  // ),
  // SizedBox(height: 20,),
  // Row(
  // mainAxisAlignment: MainAxisAlignment.center,
  // children: [
  // Text("Powered by PayStation"),
  // Text("PayStation",  style: TextStyle(
  // fontSize: 16,
  // fontWeight: FontWeight.bold,
  // color: Get.theme.primaryColor,
  // ), )
  // ],
  // )




  // ],
  // ),
  String paymentMethodCheck(String name) {
    name = name.toLowerCase();
    late String logo;
    for (var item in paymentlogos) {
      print(item.name);
      if (item.name!.toLowerCase() == name) {
        logo = item.logo!;
      }
    }
    return logo;
  }
}
