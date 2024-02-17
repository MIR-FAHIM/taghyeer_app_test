import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/withdraw/controllers/withdraw_controller.dart';
import 'package:paystation/common/ui.dart';


import '../../../routes/app_pages.dart';



class MobileBankingCashINOutTabView extends GetView<WithdrawController> {
  const MobileBankingCashINOutTabView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Size _size = MediaQuery.of(context).size;
    return Scaffold(
        //endDrawer: MobileBankDrawer(),
        appBar: AppBar(
          backgroundColor: Get.theme.primaryColor,
          elevation: 0,
          title: Text('Mobile Banking'.tr),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              Get.back();
            },
          ),
        ),
        body: Container(
          width: _size.width,
          height: _size.height,
          // margin: EdgeInsets.all(20),
          // decoration: Ui.getBoxDecoration(color: Colors.white),
          child: Column(
            children: [


            ],
          ),
        ));
  }
}
