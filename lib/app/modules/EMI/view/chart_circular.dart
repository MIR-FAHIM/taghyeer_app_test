import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:collection/collection.dart';
import 'package:paystation/app/modules/EMI/controller/emi_controller.dart';
import 'package:paystation/common/Color.dart';

class ChartBalanceBoard extends GetView<EMIController> {
  //const BalanceBoard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Obx(
            () {
          return  SizedBox(
            height: 120,
            child: Stack(
              children: [
                PieChart(
                  PieChartData(
                    sectionsSpace: 0,
                    centerSpaceRadius: 70,
                    startDegreeOffset: -90,
                    sections: paiChartSelectionDatas,
                  ),
                ),
                Positioned.fill(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Your EMI is"),
                      SizedBox(height: 10),
                      Text(
                       "BDT ${controller.emiDetails.value.data!.emiMonthly}",
                        style: Theme.of(context).textTheme.subtitle1!.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                          height: 0.5,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text("Per Month")
                    ],
                  ),
                ),
              ],
            ),
          );
        }
    );

  }
}



List<PieChartSectionData> paiChartSelectionDatas = [


  PieChartSectionData(
    color: Color(0xFF2695E2),
    value: 15,
    showTitle: false,
    radius: 18,
  ),
  PieChartSectionData(
    color:AppColors.primaryColor,
    value: 25,
    showTitle: false,
    radius: 16,
  ),
];
