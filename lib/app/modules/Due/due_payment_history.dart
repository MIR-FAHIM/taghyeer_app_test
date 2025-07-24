import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
// import 'package:paystation/app/modules/Due/customer_update_payment.dart'; // Unused import
// import 'package:paystation/app/modules/Due/gas.dart'; // Unused import
// import 'package:paystation/app/modules/Due/single_customer_due.dart'; // Unused import
// import 'package:paystation/app/modules/global_widgets/block_button_widget.dart'; // Unused import
import 'package:paystation/common/Color.dart';
import 'package:get/get.dart';

class DuePaymentHistory extends GetView<DueDashboardController> {
  const DuePaymentHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final _size = Get.size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(65), // Use Size.fromHeight for clarity
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          centerTitle: true,
          title: Text('Due Payment History'.tr),
          elevation: 0,
        ),
      ),
      body: Obx(
            () {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0), // Add padding to the body
            child: controller.duePaymentHistoryList.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history_toggle_off,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No payment history found.'.tr,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  Text(
                    'Check back later for updates.'.tr,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              itemCount: controller.duePaymentHistoryList.length,
              itemBuilder: (context, index) {
                var data = controller.duePaymentHistoryList[index];

                return Card(
                  elevation: 3, // Add a subtle shadow
                  margin: const EdgeInsets.symmetric(vertical: 8.0), // Spacing between cards
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // Rounded corners
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0), // Padding inside the card
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: AppColors.primaryColor.withOpacity(0.1), // Lighter background
                              child: Text(
                                data.dueId?.toString() ?? 'N/A', // Handle null dueId
                                style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Customer: ${data.dueCustomerName?.toString() ?? 'Unknown'}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.homeTextColor1,
                                ),
                                overflow: TextOverflow.ellipsis, // Prevent overflow
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 20, thickness: 0.8), // A subtle divider
                        data.paidAmount == null || data.paidAmount == 0.0 // Check for 0.0 as well
                            ? Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text(
                            'No payment made on this due yet.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        )
                            : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoRow(
                              label: 'Paid Amount:',
                              value: data.paidAmount!.toStringAsFixed(2) ?? '0.00',
                              valueColor: AppColors.greenTextColor, // Use a success color
                            ),
                            const SizedBox(height: 4),
                            _buildInfoRow(
                              label: 'TRX',
                              value: data.trxId!,
                              valueColor: Colors.blue, // Use a warning color
                            ),const SizedBox(height: 4),
                            _buildInfoRow(
                              label: 'Remaining Amount:',
                              value: data.remainingAmount!.toStringAsFixed(2) ?? '0.00',
                              valueColor: AppColors.redTextColor, // Use a warning color
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  // Helper widget for consistent info rows (label: value)
  Widget _buildInfoRow({required String label, required String value, required Color valueColor}) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0), // Indent slightly
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.homeTextColor3,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

// Unused helper methods can be removed
// SizedBox lineGap() {
//   return SizedBox(
//     height: 10,
//   );
// }

// SizedBox IconGap() {
//   return SizedBox(
//     width: 4,
//   );
// }
}