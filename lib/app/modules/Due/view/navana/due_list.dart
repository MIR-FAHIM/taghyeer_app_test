import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class DueList extends GetView<DueDashboardController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Due Payments'),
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
                    Text('Due Date: ${due.dueDate}'),
                    Text('Generated On: ${due.dueGenerated}'),
                    Text('Sent By: ${due.sendBy}'),
                    SizedBox(height: 16),
                  ],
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


            SizedBox(height: 8),



            SizedBox(height: 16),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }





  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              _setTimeDate(Get.context!);
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primaryColor,
              side: BorderSide(color: AppColors.primaryColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text("Remind Me"),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              _showPayOptionsDialog(Get.context!);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text("Pay Now", style: TextStyle(color: Colors.white),),
          ),
        ),
      ],
    );
  }

  void _showPayOptionsDialog(BuildContext context) {
    // Assume currentBalance is a variable that holds the current balance
    double currentBalance = 100.0; // Example balance

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("  Pay Due"),
        content: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Current Balance: ৳${currentBalance.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            InkWell(
              onTap: (){
                Navigator.pop(context);
                _payByBalance(context);
              },
              child: Card(

                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(width: Get.width*.15,
                      child: Icon(Icons.payment,color: AppColors.primaryColor,),),
                      SizedBox(
                          width: Get.width*.4,
                        child: Text('Merchant Account', style: TextStyle(color: AppColors.primaryColor,),)
                      )
                    ],
                  ),
                ),
              ),
            ),

            InkWell(
              onTap: (){
                controller.getPaymentCollectionUrl();
              },
              child: Card(

                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(width: Get.width*.15,
                        child: Icon(Icons.account_balance_wallet,color: AppColors.primaryColor,),),
                      SizedBox(
                          width: Get.width*.4,
                          child: Text('Pay By PayStation', style: TextStyle(color: AppColors.primaryColor,),)
                      )
                    ],
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: (){

              },
              child: Card(

                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(width: Get.width*.15,
                        child: Icon(Icons.payments_outlined,color: AppColors.primaryColor,),),
                      SizedBox(
                          width: Get.width*.4,
                          child: Text('Loan', style: TextStyle(color: AppColors.primaryColor,),)
                      )
                    ],
                  ),
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }

  void _setTimeDate(BuildContext context) {
    DateTime selectedDate = DateTime.now();
    TimeOfDay selectedTime = TimeOfDay.now();

    Future<void> selectDate(BuildContext context) async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2000),
        lastDate: DateTime(2101),
      );
      if (picked != null && picked != selectedDate) {
        selectedDate = picked;
      }
    }

    Future<void> selectTime(BuildContext context) async {
      final TimeOfDay? picked = await showTimePicker(
        context: context,
        initialTime: selectedTime,
      );
      if (picked != null && picked != selectedTime) {
        selectedTime = picked;
      }
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Set Notification"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text("Date: ${selectedDate.toLocal()}".split(' ')[0]),
              trailing: Icon(Icons.calendar_today),
              onTap: () => selectDate(context),
            ),
            ListTile(
              title: Text("Time: ${selectedTime.format(context)}"),
              trailing: Icon(Icons.access_time),
              onTap: () => selectTime(context),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              // Handle the setting of the notification with selectedDate and selectedTime
              Navigator.of(context).pop();
            },
            child: Text("Set Notification"),
          ),
        ],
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
                  trailing: Text('৳${item.price.toStringAsFixed(2)}'),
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

  void _payByBalance(BuildContext context) {
    // Assume currentBalance is a variable that holds the current balance
    double currentBalance = 100.0; // Example balance

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Pay Due"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Current Balance: ৳${currentBalance.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            TextFormField(
                decoration: InputDecoration(
                  label: Text('Add Your Pin'),
                )
            ),
            SizedBox(height: 10,),
            ElevatedButton.icon(
              icon: Icon(Icons.account_balance_wallet),
              label: Text("Confirm"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50), // Full width button
              ),
              onPressed: () {
                Navigator.pop(context);
                Get.showSnackbar(Ui.SuccessSnackBar(
                    message: 'Due Payment Completed.'.tr, title: 'Success'));
                // Handle payment logic
              },
            ),

          ],
        ),
      ),
    );
  }

}
