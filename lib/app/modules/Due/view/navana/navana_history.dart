import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';

class NavanaDueHistory extends GetView<DueDashboardController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Due History'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.primaryColor,
      ),
      body: Obx(() {
        if (controller.dueList.value.isNotEmpty) {
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: controller.dueList.length,
            itemBuilder: (context, index) {
              final data = controller.dueList[index];
              return _buildDueCard(data);
            },
          );
        } else {
          return Center(
            child: Text("No History Found"),
          );
        }
      }),
    );
  }
  Widget _buildDueCard(Due due) {
    return Card(
      margin: EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amount: ৳${due.amount.toStringAsFixed(2)}',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text('Paid at: ${due.dueDate}'),
                    Text('Generated On: ${due.dueGenerated}'),

                    SizedBox(height: 16),
                  ],
                ),
                Column(
                  children: [
                    OutlinedButton(
                      onPressed: () {

                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.greenTextColor,
                        side: BorderSide(color: AppColors.greenTextColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("Paid"),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        _showItemList(Get.context!, due);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryColor,
                        side: BorderSide(color: AppColors.primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("Details"),
                    ),
                  ],
                ),
              ],
            ),


            SizedBox(height: 8),




          ],
        ),
      ),
    );
  }
  void _showItemList(BuildContext context, Due due) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Items List"),
        content: Container(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: due.items.length,
            itemBuilder: (context, index) {
              final item = due.items[index];
              return Card(
                child: ListTile(
                  title: Text(item.itemName),
                  subtitle: Text('Quantity: ${item.quantity}'),
                  trailing: Text('\$${item.price.toStringAsFixed(2)}'),
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("Close"),
          ),
        ],
      ),
    );
  }

}
