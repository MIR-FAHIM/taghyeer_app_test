import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/buysell/due_customer_list_model.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/Due/Three_month_due_report.dart';
import 'package:paystation/app/modules/Due/customer_wise_due_list.dart';
import 'package:paystation/app/modules/Due/one_month_due_report.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:pie_chart/pie_chart.dart';

class DuePieChart extends GetWidget<DueDashboardController> {
  @override
  Widget build(BuildContext context) {


    final Map<String, double> dataMap = {
      "Pending":controller.grandTotalByDate.value.totalPending ==null ?0.0: double.parse(controller.grandTotalByDate.value.totalPending.toString()),
      "Paid":controller.grandTotalByDate.value.totalCompleted == null ? 0.0:  double.parse(controller.grandTotalByDate.value.totalCompleted.toString()),
    };

    return Obx(
       () {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 30),
              child: Text(
                'Total pending due ${controller.grandTotalByDate.value.totalPending ?? '0.0'}',
                style: TextStyle(
                  color: AppColors.homeTextColor3,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 5),
              child: Text(
                'Total paid due ${controller.grandTotalByDate.value.totalCompleted ??'0.0'}',
                style: TextStyle(
                  color: AppColors.homeTextColor3,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
            // SizedBox(height: 10),
            // Center(
            //   child: PieChart(
            //     dataMap: dataMap,
            //     chartType: ChartType.disc,
            //     animationDuration: Duration(milliseconds: 800),
            //     colorList: [
            //       AppColors.redTextColor.withOpacity(.7),
            //       AppColors.greenTextColor.withOpacity(.7),
            //     ],
            //     chartRadius: MediaQuery.of(context).size.width * 0.2,
            //     // legendOptions: LegendOptions(
            //     //   legendPosition: LegendPosition.top,
            //     //   showLegendsInRow: true,
            //     //   legendTextStyle: TextStyle(fontWeight: FontWeight.bold),
            //     // ),
            //     chartValuesOptions: ChartValuesOptions(
            //       showChartValuesInPercentage: false,
            //       showChartValueBackground: true,
            //       decimalPlaces: 1,
            //     ),
            //   ),
            // ),


          ],
        );
      }
    );
  }
}
