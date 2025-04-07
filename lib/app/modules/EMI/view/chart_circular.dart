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
                    sections: controller.paiChartSelectionDatas.value,
                  ),
                ),
                Positioned.fill(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Payable amount"),
                      SizedBox(height: 10),
                      controller.grpChargeBeer.value == 0 ?
                      Text(
                        "BDT ${(double.parse(controller.emiCalculatorModel.value.data!.amountOne) + double.parse(controller.emiCalculatorModel.value.data!.interest)).toStringAsFixed(2)}",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                          height: 0.5,
                        ),
                      ):
                      Text(
                        "BDT ${double.parse(controller.emiCalculatorModel.value.data!.amountOne)}",
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                          height: 0.5,
                        ),
                      ),
                      SizedBox(height: 10,),
                      Text("Rate: ${controller.emiCalculatorModel.value.data!.emiRate}%"),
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




