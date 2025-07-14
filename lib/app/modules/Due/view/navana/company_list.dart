import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';

class CompanyList extends GetView<DueDashboardController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Vendors'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.primaryColor,
        actions: [
          IconButton(
              onPressed: (){
Get.toNamed(Routes.NAVANADUEHISTORY);
              },
              icon: Icon(Icons.history))
        ],
      ),

      body: Obx(() {
        if (controller.companyList.value.isNotEmpty) {
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: controller.companyList.length,
            itemBuilder: (context, index) {
              final data = controller.companyList[index];
              return _buildDueCard(data);
            },
          );
        } else {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.receipt,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  "No Due Payments",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "You don't have any pending payments",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          );
        }
      }),
    );
  }

  Widget _buildDueCard(dynamic data) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDueHeader(data),
            const Divider(height: 24),
            _buildDueDetails(data),
            const SizedBox(height: 16),
            _buildActionButtons(data),
          ],
        ),
      ),
    );
  }

  Widget _buildDueHeader(dynamic data) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              data.name.substring(0, 1).toUpperCase(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                data.description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.red.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            "${data.count} Pending",
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDueDetails(dynamic data) {
    return Column(
      children: [
        _buildDetailRow("Total Due", "৳${data.totalDue.toStringAsFixed(2)}", Colors.red),
        const SizedBox(height: 8),
        _buildDetailRow("Total Paid", "৳${data.totalPaid.toStringAsFixed(2)}", Colors.green),
        const SizedBox(height: 8),
        _buildDetailRow("Next Payment", data.nextPayment, Colors.blue),
      ],
    );
  }

  Widget _buildDetailRow(String title, String value, Color color) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(dynamic data) {
    return Row(
      children: [

        Expanded(
          child: ElevatedButton(
            onPressed: () {
            Get.toNamed(Routes.NAVANADUELIST);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text("View Details", style: TextStyle(color: Colors.white),),
          ),
        ),
      ],
    );
  }

}
