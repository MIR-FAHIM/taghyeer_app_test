import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/bank_information/controllers/bank_information_controller.dart';
import 'package:paystation/app/modules/bank_information/widgets/bank.dart';
import 'package:paystation/app/modules/bank_information/widgets/mobile_bank.dart';
import 'package:paystation/app/modules/benificiary/controller/benificiary_controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';


class MyBenificiaryList extends GetView<BenificiaryController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,

        body: Obx((){
          if( controller.myBenificiaryList.value.isNotEmpty ){
          return  SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: Get.height*.8,
                    child: ListView.builder(
                      itemCount: controller.myBenificiaryList.value.length,
                        itemBuilder: (buildContext, index){
                        var data = controller.myBenificiaryList.value[index];
                        return   Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          margin: const EdgeInsets.only(top: 20),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                infoRow("Account Number", data.accNo),
                                infoRow("Customer Name", data.customerName),
                                infoRow("Outlet Name", data.outletName),
                                infoRow("Mobile No", controller.maskMobile(data.mobileNo)),
                                BlockButtonWidget(
                                  onPressed: () {


                                      Get.dialog(
                                        AlertDialog(
                                          title: Text("Transfer Balance".tr),
                                          content: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              TextField(
                                                keyboardType: TextInputType.phone,
                                                controller: controller.transferAmount.value,
                                                decoration: InputDecoration(labelText: "Amount"),
                                              ),
                                              TextField(
                                                controller: controller.pin.value,
                                                keyboardType: TextInputType.phone,
                                                decoration: InputDecoration(labelText: "Pin"),
                                              ),

                                            ],
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Get.back(),
                                              child: Text("Cancel"),
                                            ),
                                            ElevatedButton(
                                              onPressed: () {
                                                controller.balanceTransferBenificiaryController(
                                                    data.accNo);
                                              },
                                              child: Text("Confirm"),
                                            ),
                                          ],
                                        ),
                                      );


                                  },
                                  color: AppColors.themeAppColor,
                                  text: Text(
                                    "Transfer Amount".tr,
                                    style: Get.textTheme.bodyMedium!.merge(
                                        const TextStyle(color: Colors.white)),
                                  ),
                                ).paddingSymmetric(vertical: 10, horizontal: 20),

                              ],
                            ),
                          ),
                        );
                        }),
                  ),


                  SizedBox(
                    height: 20,
                  ),

                ],
              ),
            );
          }else{
          return  Container(
              height: Get.size.height,
              child: Center(
                child:Text("You Do Not Have Any Benificiary."),
              ),
            );
          }
        })




      );
  }

  Widget infoRow(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: Text("$title:", style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text(value ?? "-", style: TextStyle(color: Colors.grey[800]))),
        ],
      ),
    );
  }
}
