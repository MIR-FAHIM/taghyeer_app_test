import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/rtn/controller/rtn_controller.dart';
import 'package:paystation/app/modules/rtn/view/amount_dialogue.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class RtnHistory extends GetView<RtnController> {


  @override
  Widget build(BuildContext context) {
    final _size = Get.size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          centerTitle: true,
          title: Text(
            'RTN History'.tr,
            style: TextStyle(fontSize: 16),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () => Get.back(),
          ),
          elevation: 0,
        ),
      ),
      body:


         Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [

              SizedBox(height: 16),

              Container(
                height: Get.height*.8,
                color: Colors.white,
                child: ListView.builder(
                  itemCount: controller.rtnHistory.value.length,
                    itemBuilder: (context, index){
                    var data = controller.rtnHistory.value[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                      margin: const EdgeInsets.all(12),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoRow('Merchant Name:', data.merchantName),
                            const SizedBox(height: 8),
                            _buildInfoRow('Amount:', data.amount),
                            const SizedBox(height: 8),
                            _buildInfoRow('Transaction ID:', data.transactionId),
                            const SizedBox(height: 8),
                            _buildInfoRow('Time:', data.trxTime.toString()),
                            const SizedBox(height: 8),
                            _buildInfoRow(
                              'Delivery Status:',
                              data.isDelivered == 0 ? 'Not Delivered' : 'Delivered',
                              isStatus: true,
                              isDelivered: data.isDelivered == 1,
                            ),
                          ],
                        ),
                      ),
                    );
              }
                ),
              ),




            ],
          ),
        )

    );
  }
  Widget _buildInfoRow(String label, String value, {bool isStatus = false, bool isDelivered = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          flex: 5,
          child: Text(
            value,
            style: isStatus
                ? TextStyle(
              color: isDelivered ? Colors.green : Colors.red,
              fontWeight: FontWeight.w600,
            )
                : const TextStyle(),
          ),
        ),
      ],
    );
  }
}
