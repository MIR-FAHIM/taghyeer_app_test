import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/buysell/due_customer_list_model.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/modules/Due/Three_month_due_report.dart';
import 'package:paystation/app/modules/Due/customer_wise_due_list.dart';
import 'package:paystation/app/modules/Due/one_month_due_report.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/ui.dart';

class DueDashboard extends GetView<DueDashboardController> {
  @override
  Widget build(BuildContext context) {
    String? selectedCustomer;


        return Scaffold(
          appBar: AppBar(
              title: Text("Due Dashboard"),
            actions: [

              InkWell(
                onTap: (){
Get.toNamed(Routes.DUEPAYMENTHISTORY);
                },
                  child: Icon(Icons.history)),
              SizedBox(width: 10,),
              InkWell(
                onTap: (){
                  controller.showAddCustomerDialog(context);
                },
                  child: Icon(Icons.info_outline_rounded)),
              SizedBox(width: 10,),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard("Collection", "0", false),
                      _buildStatCard("Collected Amount", controller.collectedDue.value, false),
                    ],
                  )),
                  // Total Due & Today's Due
                  Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard("Total Due", controller.pendingDue.value, true),
                      InkWell(
                        onTap: (){
                          controller.selectedStartDate.value = DateTime.now().toString();
                          controller.selectedEndDate.value = DateTime.now().toString();
                          print("start date is ${controller.selectedStartDate.value} and end date is ${controller.selectedEndDate.value}");
                          controller.getDueByDate(1);
                        },
                          child: _buildStatCard("Today's Due", "0", true)),
                    ],
                  )),
                  SizedBox(height: 20),


        // Quick Report Buttons Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _reportShortcut(
                        label: '1 Month',
                        color: Color(0xFF00AEF0),
                        iconPath: 'assets/due/hand.png',
                        onTap: () {

                          controller.selectedStartDate.value = DateTime.now().subtract(Duration(days: 30)).toString();
                          controller.selectedEndDate.value = DateTime.now().toString();
                          print("start date is ${controller.selectedStartDate.value} and end date is ${controller.selectedEndDate.value}");
                          controller.getDueByDate(1);
                        },
                      ),
                      _reportShortcut(
                        label: '3 Months',
                        color: Color(0xFF00A653),
                        iconPath: 'assets/due/hand.png',
                        onTap: () {
                          controller.selectedStartDate.value = DateTime.now().subtract(Duration(days: 90)).toString();
                          controller.selectedEndDate.value = DateTime.now().toString();
                          print("start date is ${controller.selectedStartDate.value} and end date is ${controller.selectedEndDate.value}");
                          controller.getDueByDate(1);
                        },
                      ),

                      _reportShortcut(
                        label: 'Customer',
                        color: Color(0xFFE61A23),
                        iconPath: 'assets/due/hand.png',
                        onTap: () => Get.to(CustomerWiseDueList()),
                      ),
                    ],
                  ),

                  SizedBox(height: Get.height*.05),
                  // Customer Dropdown
                  Obx(() => Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white, // Background color of the container
                      borderRadius: BorderRadius.circular(12), // Rounded corners
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26, // Shadow color
                          blurRadius: 6, // Spread of the shadow
                          offset: Offset(0, 4), // Shadow position
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Obx(() => Container(
                              width: Get.width * 0.7,
                              height: Get.height * 0.08,
                              child: DropdownButtonFormField<DatumCustomer>(
                                decoration: InputDecoration(
                                  labelText: "Select Customer",
                                  border: OutlineInputBorder(), // optional for better UI
                                ),
                                value: controller.selectedCustomer.value,
                                items: controller.customerList.map((customer) {
                                  return DropdownMenuItem<DatumCustomer>(
                                    value: customer,
                                    child: Text(customer.name ?? 'Unnamed'),
                                  );
                                }).toList(),
                                onChanged: (DatumCustomer? value) {
                                  controller.selectedCustomer.value = value!;
                                },
                              ),
                            )),
                            IconButton(
                              icon: Icon(Icons.contacts, color: Colors.blue),
                              onPressed: () => _showAddCustomerDialog(context),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        // Amount
                        TextField(
                          controller: controller.amountController.value,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(labelText: "Amount"),
                        ),
                        SizedBox(height: 10),
                        // Details
                        TextField(
                          controller: controller.detailsController.value,
                          decoration: InputDecoration(labelText: "Details"),
                        ),
                      ],
                    ),
                  )),


                  SizedBox(height: Get.height*.1),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [


                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade50, // Smooth red color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8), // Rounded corners for smoothness
                          ),
                        ),
                        onPressed: () => controller.addDue(),
                        child: Text("Add Due"),
                      ),
                    ],
                  ),



                ],
              ),
            ),
          ),
        );

  }

  void _showAddCustomerDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: Text("Add New Customer"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller.nameController.value,
              decoration: InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: controller.mobileController.value,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: "Mobile"),
            ),
            TextField(
              controller: controller.emailController.value,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(labelText: "Email"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final name = controller.nameController.value.text.trim();
              final mobile = controller.mobileController.value.text.trim();
              final email = controller.emailController.value.text.trim();

              if(mobile.length != 11 ){
                Get.showSnackbar(
                    Ui.ErrorSnackBar(message: 'Add a valid number', title: 'Error'.tr));
              }else{
                controller.addNewCustomerDue(name, mobile, email);
                controller.nameController.value.clear();
                controller.mobileController.value.clear();
                controller.emailController.value.clear();
              }


            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }
  Widget _reportShortcut({
    required String label,
    required Color color,
    required String iconPath,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 4),
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Color(0xFFF2F3F3),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Column(
            children: [
              Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  color: Color(0xFFE2E2E2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: Image.asset(
                    iconPath,
                    width: 20,
                    height: 20,
                    color: color,
                  ),
                ),
              ),
              SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: color,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildStatCard(String title, String value, isRed) {
    return Card(

      elevation: 3,
      child: Container(
        color:  isRed ?Colors.redAccent.withOpacity(.05):Colors.transparent,
        width: 150,
        height: 80,
        padding: EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text("$value Tk",
                style: TextStyle(fontSize: 18, color: Colors.green)),
          ],
        ),
      ),
    );
  }
}
