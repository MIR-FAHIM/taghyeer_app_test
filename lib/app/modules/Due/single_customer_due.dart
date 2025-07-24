import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:get/get.dart';

class SingleCustomerDue extends GetView<DueDashboardController> {
  const SingleCustomerDue({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    final _size = Get.size;
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,
            centerTitle: true,
            title: Text('Customer Due'.tr),
            elevation: 0,
          ),
        ),
        body: Obx(
          () {
            return Container(
              width: _size.width,
              height: _size.height,
              // margin: EdgeInsets.all(20),
              // decoration: Ui.getBoxDecoration(color: Colors.white),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: _size.height * 0.05,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 15, top: 10),
                          child: Container(
                            width: _size.width * 0.55,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.customerDueList.value[0].customerName,
                                  style: TextStyle(
                                      color: AppColors.homeTextColor1,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                Text(
                                  controller.customerDueList.value[0].customerMobile,
                                  style: TextStyle(
                                      color: AppColors.homeTextColor3,
                                      fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ),
                        controller.customerDueListPaid.value.isNotEmpty?    BlockButtonWidget(
                          width: Get.width * .3,
                          onPressed: () {
                            Get.toNamed(Routes.PAIDDUEHISTORY);
                          },
                          color: AppColors.themeAppColor,
                          text: Text(
                            "See Paid Due".tr,
                            style: Get.textTheme.bodyMedium!
                                .merge(const TextStyle(
                                color: Colors.white,
                                fontSize: 12)),
                          ),
                        ).paddingSymmetric(
                            vertical: 5, horizontal: 10) :Container(),


                      ],
                    ),
                    SizedBox(height: 30),

                    Container(
                        height: _size.height * 0.5,
                        width: _size.width,
                        child: Column(
                          children: [
                            //table heading
                            Container(
                              width: _size.width,
                              height: 50,
                              color: AppColors.SectionHighLightCardBg,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                children: [

                                  Row(
                                    children: [
                                      Checkbox(
                                          value: controller.allCheck.value,
                                          onChanged: (e){
                                            controller.allCheck.value = e!;
                                            controller.customerDueList.value.forEach((action){
                                              controller.toggleDueSelection(action);
                                            });

                                          }),
                                      controller.dueListID.isEmpty?Container():
                                      Text(
                                        controller.dueListID.length.toString(),
                                        style: TextStyle(
                                            color:
                                            AppColors.homeTextColor1,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding:
                                    const EdgeInsets.only(left: 0),
                                    child: Text(
                                      'Name&Date'.tr,
                                      style: TextStyle(
                                          color:
                                          AppColors.homeTextColor1,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                  ),

                                  Text(
                                    'Transaction'.tr,
                                    style: TextStyle(
                                        color: AppColors.homeTextColor1,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        right: 15),
                                    child: Text(
                                      'quantity'.tr,
                                      style: TextStyle(
                                          color:
                                          AppColors.homeTextColor1,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            //table content

                            Container(
                              height: Get.height*.4,
                              child: ListView.builder(
                                itemCount: controller.customerDueList.value.length,
                                  itemBuilder: (context, index){
                                  var data = controller.customerDueList.value[index];
                                  return  Obx(
                                          () {
                                        return InkWell(
                                          onTap: (){
                                            Get.dialog(
                                              AlertDialog(
                                                title: Text("Details of due id:${data.id.toString()}", style: TextStyle(fontSize: 12),),
                                                content: Text(data.details, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, ),),

                                              ),
                                            );
                                          },
                                          child: Container(
                                            width: _size.width,
                                            height: 50,
                                            color: data.isPaid == 1? Colors.blue.withOpacity(.2):Colors.white,
                                            child: Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                data.isPaid == 1? 
                                                Container(
                                                  width:50,
                                                  height:50,
                                                ):
                                                SizedBox(
                                                  width:50,
                                                  height:50,
                                                  child: Checkbox(
                                                    value: controller.selectedDueListIDModel.contains(data),
                                                    onChanged: (bool? value) {
                                                      controller.toggleDueSelection(data);
                                                    },

                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                  const EdgeInsets.only(left: 15),
                                                  child:data.dueLastDate == null
                                                      ?Text(

                                                    'No Data',
                                                    style: TextStyle(
                                                        color:
                                                        AppColors.homeTextColor1,
                                                        fontSize: 14),
                                                  )
                                                      :SizedBox(
                                                    width: Get.width*.25,
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          data.customerName,
                                                          style: TextStyle(
                                                              color: AppColors.homeTextColor1,
                                                              fontSize: 14),
                                                        ),
                                                        Text(

                                                          DateFormat.yMd().format(DateTime.parse(data.dueLastDate!)),
                                                          style: TextStyle(
                                                              color:
                                                              AppColors.homeTextColor1,
                                                              fontSize: 12),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: Get.width*.25,
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      data.paidAmountTotal  == null ?
                                                      Text(
                                                        'Not Paid',
                                                        style: TextStyle(
                                                            color: AppColors.redTextColor,
                                                            fontSize: 12),
                                                      ):Text(
                                                        '${data.paidAmountTotal} paid',
                                                        style: TextStyle(
                                                            fontWeight: FontWeight.bold,
                                                            color: AppColors.greenTextColor,
                                                            fontSize: 12),
                                                      ),
                                                      data.isPaid == 1?
                                                      Text(
                                                        'Full paid',
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontSize: 12),
                                                      ):Text(
                                                        'Pending:${data.pendingAmountTotal}',
                                                        style: TextStyle(
                                                            color: AppColors.homeTextColor1,
                                                            fontSize: 12),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: Get.width*.2,
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(
                                                        right: 15),
                                                    child: Text(
                                                      data.amount,
                                                      style: TextStyle(
                                                          color:
                                                          AppColors.homeTextColor1,
                                                          fontSize: 14),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }
                                  );
                                  })
                            ),




                          ],
                        )),

                    //table content

                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 2,
                      color: Colors.grey,
                    ),
                    lineGap(),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 15, 10),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.payment,
                                  color: AppColors.primaryColor,
                                  size: 15,
                                ),
                                IconGap(),
                                Text('Total due'.tr + ' : ',
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context).primaryColor)),
                                Text(controller.formattedTotalDueAmount,
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black54)),
                              ],
                            ),
                          ),
                        ],
                      ),

                    ),
                    SizedBox(height: Get.height*.1,),

                    controller.selectedDueListIDModel.length == 1?
                    Row(
                      children: [

                        BlockButtonWidget(
                          width: Get.width * .44,
                          onPressed: () {
                            controller.makeDuePaymentShare();
                          },
                          color: AppColors.themeAppColor,
                          text: Text(
                            "Share payment link".tr,
                            style: Get.textTheme.bodyMedium!.merge(const TextStyle(color: Colors.white, fontSize: 12)),
                          ),
                        ).paddingSymmetric(vertical: 5, horizontal: 10),
                        BlockButtonWidget(
                          width: Get.width * .44,
                          onPressed: () {
                            controller.alertSMSConfirm(context);
                          },
                          color: AppColors.themeAppColor,
                          text: Text(
                            "Send SMS".tr,
                            style: Get.textTheme.bodyMedium!.merge(const TextStyle(color: Colors.white, fontSize: 12)),
                          ),
                        ).paddingSymmetric(vertical: 5, horizontal: 10),
                      ],
                    ):       Center(
                      child: BlockButtonWidget(
                        width: Get.width * .7,
                        onPressed: () {
                          controller.alertSMSConfirm(context);
                        },
                        color: AppColors.themeAppColor,
                        text: Text(
                          "Send SMS".tr,
                          style: Get.textTheme.bodyMedium!.merge(const TextStyle(color: Colors.white, fontSize: 12)),
                        ),
                      ).paddingSymmetric(vertical: 5, horizontal: 10),
                    ),
                  ],
                ),
              ),
            );
          }
        ));
  }

  SizedBox lineGap() {
    return SizedBox(
      height: 10,
    );
  }

  SizedBox IconGap() {
    return SizedBox(
      width: 4,
    );
  }
}
