import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/Due/Widget/due_pie_chart.dart'; // Ensure this is still used if relevant
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';

import 'package:get/get.dart';

class OneMonthReport extends GetView<DueDashboardController> {
  const OneMonthReport({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _size = Get.size;
    return PopScope(
      canPop: false, // Block pop initially
      onPopInvoked: (didPop) async {
        if (didPop) {
          // This means pop happened *despite* canPop: false, which shouldn't happen
          // unless you manually popped it after user confirmation.
          return;
        }



          controller.clearData(); // Clear the list if user confirms
          Get.back(); // Manually pop the route if user confirmed

      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(65), // Use Size.fromHeight for clarity
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,
            centerTitle: true,
            title: Text('Total due'.tr),
            elevation: 0,
          ),
        ),
        body: Obx(
              () {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0), // Consistent padding for the whole body
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Align content to the start
                children: [
                  // --- Date Filtering and Summary Section (Enhanced) ---
                  Card(
                    elevation: 4, // Subtle shadow for depth
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    margin: EdgeInsets.zero, // Remove default card margin, use parent padding
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Filter Due Records',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryColor,
                                ),
                              ),

                              Text(
                                'Selected(${controller.dueListID.length})',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.normal,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),

                          // Date Filter Chips
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildDateChip('One Month', () {

                                controller.selectedEndDate.value = DateTime.now().toIso8601String();
                                controller.selectedStartDate.value = DateTime.now().subtract(Duration(days: 30)).toIso8601String();
                                controller.getDueByDate(0);
                                // Add your logic to fetch data for "One Month"
                              }),
                              _buildDateChip('Three Months', () {

                                controller.selectedEndDate.value = DateTime.now().toIso8601String();
                                controller.selectedStartDate.value = DateTime.now().subtract(Duration(days: 90)).toIso8601String();
                                controller.getDueByDate(0);
                                // Add your logic to fetch data for "Three Months"
                              }),
                              _buildDateChip('One Year', () {

                                controller.selectedEndDate.value = DateTime.now().toIso8601String();
                                controller.selectedStartDate.value = DateTime.now().subtract(Duration(days: 365)).toIso8601String();
                                controller.getDueByDate(0);
                                // Add your logic to fetch data for "One Year"
                              }),
                            ],
                          ),
                          const SizedBox(height: 5),

                          // Custom Date Range Picker
                          InkWell(
                            onTap: () async {
                              final DateTimeRange? picked = await showDateRangePicker(
                                context: context,
                                firstDate: DateTime(2000), // Adjust as needed
                                lastDate: DateTime(2101), // Adjust as needed
                                initialDateRange: DateTimeRange(
                                  start: DateTime.parse(controller.selectedStartDate.value),
                                  end: DateTime.parse(controller.selectedEndDate.value),
                                ),
                                builder: (context, child) {
                                  return Theme(
                                    data: ThemeData.light().copyWith(
                                      primaryColor: AppColors.primaryColor, // Header background color
                                      colorScheme: ColorScheme.light(primary: AppColors.primaryColor), // Selected day color
                                      buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
                                    ),
                                    child: child!,
                                  );
                                },
                              );
                              if (picked != null) {
                                controller.selectedStartDate.value = picked.start.toIso8601String();
                                controller.selectedEndDate.value = picked.end.toIso8601String();
                                // Call your data fetching method here if needed
                          controller.getDueByDate(0);
                              }
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: AppColors.SectionCardBg,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.greenTextColor ?? Colors.grey.shade300, width: 1.0), // Add a subtle border
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${DateFormat('dd-MM-yyyy').format(DateTime.parse(controller.selectedStartDate.value))} - ${DateFormat('dd-MM-yyyy').format(DateTime.parse(controller.selectedEndDate.value))}',
                                    style: TextStyle(
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Icon(Icons.calendar_today, color: AppColors.primaryColor, size: 20),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Divider(color: Colors.grey.shade300), // A clean divider
                          const SizedBox(height: 5),

                          // Total Due Summaries
                          _buildTotalDueRow(
                            label: 'Total pending due:',
                            value: controller.grandTotalByDate.value.totalPending ?? '0.0',
                            color: AppColors.homeTextColor3,
                          ),
                          const SizedBox(height: 8),
                          _buildTotalDueRow(
                            label: 'Total paid due:',
                            value: controller.grandTotalByDate.value.totalCompleted ?? '0.0',
                            color: AppColors.homeTextColor3,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // --- End of Date Filtering and Summary Section ---

                  SizedBox(height: 10),

                  // Your existing table heading and content
                  Container(
                      height: Get.height*.45, // Consider making this height dynamic or using Flexible/Expanded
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
                                Checkbox(
                                    value: controller.allCheck.value,
                                    onChanged: (e) {
                                      controller.allCheck.value = e!;
                                      controller.dueListByDate.value.forEach((action) {
                                        controller.toggleDueSelectionByDate(action);
                                      });
                                    }),
                                Padding(
                                  padding: const EdgeInsets.only(left: 0),
                                  child: Text(
                                    'Name&Date'.tr,
                                    style: TextStyle(
                                        color: AppColors.homeTextColor1,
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
                                  padding: const EdgeInsets.only(right: 15),
                                  child: Text(
                                    'quantity'.tr,
                                    style: TextStyle(
                                        color: AppColors.homeTextColor1,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          controller.dueListByDate.value.isNotEmpty
                              ? Container(
                              height: Get.height * .38,

                              child: ListView.builder(
                                  itemCount: controller.dueListByDate.value.length,
                                  itemBuilder: (context, index) {
                                    var data = controller.dueListByDate.value[index];

                                    return InkWell(
                                      onTap: () {
                                        Get.dialog(
                                          AlertDialog(
                                            title: Text(
                                              "Details of due id:${data.id.toString()}",
                                              style: TextStyle(fontSize: 12),
                                            ),
                                            content: Container(
                                              height: Get.height*.1,
                                              child: Column(
                                                children: [
                                                  Text(
                                                    data.details!,
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                  TextButton(
                                                      onPressed: (){
                                                        controller.dueDetailsData.value = data;
                                                        Get.toNamed(Routes.DUEDETAILS);
                                                      },
                                                      child: Text('View Details'))
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        width: _size.width,

                                        height: 50,
                                        color: data.isPaid == 1 ? Colors.blue.withOpacity(.2) : Colors.blue.withOpacity(.05),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            data.isPaid == 1
                                                ? Container(
                                              width: 50,
                                              height: 50,
                                            )
                                                : SizedBox(
                                              width: 50,
                                              height: 50,
                                              child: Checkbox(
                                                value: controller.selectedDueListIDModelByDate.contains(data),
                                                onChanged: (bool? value) {
                                                  controller.toggleDueSelectionByDate(data);
                                                },
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(left: 15),
                                              child: data.dueLastDate == null
                                                  ? Text(
                                                'No Data',
                                                style: TextStyle(color: AppColors.homeTextColor1, fontSize: 14),
                                              )
                                                  : SizedBox(
                                                width: Get.width * .25,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      data.name!,
                                                      style: TextStyle(color: AppColors.homeTextColor1, fontSize: 14),
                                                    ),
                                                    Text(
                                                      DateFormat.yMd().format(DateTime.parse(data.dueLastDate!)),
                                                      style: TextStyle(color: AppColors.homeTextColor1, fontSize: 12),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: Get.width * .25,
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  data.paidAmountTotal == null
                                                      ? Text(
                                                    'Not Paid',
                                                    style: TextStyle(color: AppColors.redTextColor, fontSize: 12),
                                                  )
                                                      : Text(
                                                    '${data.paidAmountTotal} paid',
                                                    style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        color: AppColors.greenTextColor,
                                                        fontSize: 12),
                                                  ),
                                                  data.isPaid == 1
                                                      ? Text(
                                                    'Full paid',
                                                    style: TextStyle(color: Colors.blue, fontSize: 12),
                                                  )
                                                      : Text(
                                                    'Pending:${data.pendingAmountTotal}',
                                                    style: TextStyle(color: AppColors.homeTextColor1, fontSize: 12),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              width: Get.width * .2,
                                              child: Padding(
                                                padding: const EdgeInsets.only(right: 15),
                                                child: Text(
                                                  data.amount!,
                                                  style: TextStyle(color: AppColors.homeTextColor1, fontSize: 14),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }))
                              : Container(height: Get.height * .3, child: Center(child: Text("No Due Found in this date."))),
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
                                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                              controller.grandTotalByDate.value.totalPending == null
                                  ? Text('No Data',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black54))
                                  : Text(controller.grandTotalByDate.value.totalPending.toString(),
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black54)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),


                  controller.selectedDueListIDModelByDate.length == 1?
                  Row(
                    children: [

                      BlockButtonWidget(
                        width: Get.width * .4,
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
                        width: Get.width * .4,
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
            );
          },
        ),
      ),
    );
  }

  // Helper widget for date chips
  Widget _buildDateChip(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Chip(
        label: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white, // Text color for chips
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor:AppColors.primaryColor, // Use a defined chip background color
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppColors.primaryColor ?? Colors.grey.shade400, width: 0.8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
    );
  }

  // Helper widget for total due rows
  Widget _buildTotalDueRow({required String label, required String value, required Color color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 14, // Slightly larger font for prominence
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 14, // Slightly larger font for prominence
          ),
        ),
      ],
    );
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