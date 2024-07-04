import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

import '../controllers/e_ticket_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:paystation/app/models/icon_model.dart';

class ETicketView extends GetView<ETicketController> {
  final _size = Get.size;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          centerTitle: true,
          title: Text('E-ticketing'.tr),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () => Get.back(),
          ),
          elevation: 0,
          actions: [
            IconButton(
                onPressed: () {
                  Get.toNamed(Routes.Notification_View);
                },
                icon: Icon(
                  CupertinoIcons.bell,
                  color: Colors.white70,
                )),
          ],
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                width: _size.width,
                decoration: Ui.getBoxDecoration(
                  color: Colors.white,
                  radius: 8,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Text('Make extra money by selling tickets'.tr),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Column(
              children: List.generate(eticket.length, (index) {
                return InkWell(
                  onTap: eticket[index].press,

                  child: Padding(
                    padding:
                        const EdgeInsets.only(left: 15.0, right: 15, bottom: 20),
                    child: Container(
                      width: _size.width,
                      decoration: Ui.getBoxDecoration(
                        color: Colors.white,
                        radius: 8,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 15,
                            ),
                            Image.asset(
                              eticket[index].image!,
                              height: 50,
                              width: 50,
                              color: AppColors.themeAppColor,
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            Row(
                              children: [
                                Container(
                                  width: Get.width*.15,
                                  child: Text(
                                    "${eticket[index].title!.tr}", style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                SizedBox(width: 50,),
                                eticket[index].title == "Bus"?
                                Text(
                                  "Purchase Ticket Now",style: TextStyle(fontSize: 12, color: Colors.green),
                                )
                       : Text(
                        "(Upcoming...)",style: TextStyle(fontSize: 12, color: Colors.redAccent),
                      ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
