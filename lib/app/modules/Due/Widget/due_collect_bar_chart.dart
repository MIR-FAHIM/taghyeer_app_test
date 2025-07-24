import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/buysell/due_customer_list_model.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/Due/Three_month_due_report.dart';
import 'package:paystation/app/modules/Due/customer_wise_due_list.dart';
import 'package:paystation/app/modules/Due/one_month_due_report.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class DueBarChart extends GetWidget<DueDashboardController> {
  @override
  Widget build(BuildContext context) {



    return   Container(
      height: Get.height*.2, // Fixed height for the chart
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: AppColors.SectionCardBg,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: _getMaxYValue(controller.monthlyDueChartData.value), // Calculate max Y dynamically
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(

              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                String month = controller.monthlyDueChartData.value[groupIndex].month;
                String amountType = rodIndex == 0 ? 'Created' : 'Collected';
                return BarTooltipItem(
                  '$month\n$amountType: \$${rod.toY.toStringAsFixed(2)}',
                  const TextStyle(color: Colors.white),
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                getTitlesWidget: (value, meta) {
                  final monthData = controller.monthlyDueChartData.value;
                  if (value.toInt() >= 0 && value.toInt() < monthData.length) {
                    return SideTitleWidget(
                      axisSide: meta.axisSide,
                      space: 4,
                      child: Text(monthData[value.toInt()].month, style: const TextStyle(fontSize: 10)),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) {
                  // Show a few labels on the Y-axis
                  if (value == 0 || value == _getMaxYValue(controller.monthlyDueChartData.value) / 2 || value == _getMaxYValue(controller.monthlyDueChartData.value)) {
                    return Text(value.toInt().toString(), style: const TextStyle(fontSize: 10));
                  }
                  return const Text('');
                },
              ),
            ),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(
            show: false, // No borders around the chart
          ),
          barGroups: controller.monthlyDueChartData.value.asMap().entries.map((entry) {
            int index = entry.key;
            MonthlyDueData data = entry.value;
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: data.createdAmount,
                  color: AppColors.primaryColor, // Color for created amount
                  width: 10,
                  borderRadius: BorderRadius.circular(3),
                ),
                BarChartRodData(
                  toY: data.collectedAmount,
                  color: AppColors.greenTextColor, // Color for collected amount
                  width: 10,
                  borderRadius: BorderRadius.circular(3),
                ),
              ],
              showingTooltipIndicators: [], // Initially no tooltips
              // Add spacing between groups of bars if needed
              barsSpace: 4,
            );
          }).toList(),
          gridData: FlGridData(
            show: true,
            drawHorizontalLine: true,
            drawVerticalLine: false,
            horizontalInterval: (_getMaxYValue(controller.monthlyDueChartData.value) / 5).clamp(100.0, double.infinity), // Adjust interval as needed
            getDrawingHorizontalLine: (value) => FlLine(
              color: Colors.grey.shade200,
              strokeWidth: 0.5,
            ),
          ),
        ),
      ),
    );

  }



  double _getMaxYValue(List<MonthlyDueData> data) {
    if (data.isEmpty) return 100.0; // Default max Y if no data
    double maxCreated = data.map((e) => e.createdAmount).reduce((a, b) => a > b ? a : b);
    double maxCollected = data.map((e) => e.collectedAmount).reduce((a, b) => a > b ? a : b);
    return (maxCreated > maxCollected ? maxCreated : maxCollected) * 1.2; // Add some padding
  }

}
