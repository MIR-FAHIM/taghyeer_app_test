import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paystation/app/models/buysell/due_customer_list_model.dart'; // Assuming this is needed for the model
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/common/Color.dart'; // Assuming AppColors is defined here

class DueDetails extends GetWidget<DueDashboardController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Due Details'),
   // Assuming you have an appBarColor
      ),
      body: Obx(() {
        final dueDetails = controller.dueDetailsData.value;
        return SingleChildScrollView( // Use SingleChildScrollView for potential overflow
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Customer Information Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: const EdgeInsets.only(bottom: 20),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Customer Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.homeTextColor1, // Use a prominent color
                        ),
                      ),
                      const Divider(height: 20, thickness: 1),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                         Text('Due ID: ${dueDetails.id.toString()}'),
                          Text(DateFormat('dd-MM-yyyy').format(dueDetails.createdAt!)),
                        ],
                      ),
                      _buildDetailRow('Customer Name:', dueDetails.name ?? 'N/A'),
                      _buildDetailRow('Customer Mobile:', dueDetails.mobile ?? 'N/A'),

                    ],
                  ),
                ),
              ),

              // Due Details Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: const EdgeInsets.only(bottom: 20),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Due Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.homeTextColor1,
                        ),
                      ),
                      const Divider(height: 20, thickness: 1),
                      _buildDetailRow('Due Details:', dueDetails.details ?? 'N/A'),
                      _buildDetailRow('Original Amount:', '${dueDetails.amount ?? 'N/A'}'),
                      _buildDetailRow('Collected Amount:', '${dueDetails.paidAmountTotal ?? 'N/A'}'),
                      _buildDetailRow('Pending Amount:', '${dueDetails.pendingAmountTotal ?? 'N/A'}'),
                    ],
                  ),
                ),
              ),

              // Status Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Status:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.homeTextColor1,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: (dueDetails.isPaid ==0) ? Colors.green.shade100 : Colors.red.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          (dueDetails.isPaid==0) ? 'Pending' : 'Pending',
                          style: TextStyle(
                            color: (dueDetails.isPaid==0) ? Colors.green.shade800 : Colors.red.shade800,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                color: AppColors.homeTextColor3,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: AppColors.homeTextColor2, // A slightly different color for value
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}