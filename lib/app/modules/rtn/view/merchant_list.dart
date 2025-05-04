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

class RtnMerchantList extends GetView<RtnController> {


  @override
  Widget build(BuildContext context) {
    final _size = Get.size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(65, 65),
        child: AppBar(
          backgroundColor: AppColors.themeAppColor,
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: (){
                Get.toNamed(Routes.RTN_HISTORY);
              },

             icon:   Icon(Icons.history))
          ],
          title: Text(
            'RTN Merchant'.tr,
            style: TextStyle(fontSize: 16),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () => Get.back(),
          ),
          elevation: 0,
        ),
      ),
      body: Obx(() {
        final allMerchants = controller.rtnMerchantList.value;

        if (allMerchants.isEmpty) {
          return Center(child: Text("No Data Found"));
        }

        // Filter based on search input
        final filteredMerchants = allMerchants.where((merchant) {
          final searchText = controller.searchController.text.toLowerCase();
          return merchant.company!.toLowerCase().contains(searchText);
        }).toList();

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [

              SizedBox(height: 16),

                  Container(
                    height: 45,
                    color: Colors.white,
                    child: DropdownSearch<String>(
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        searchFieldProps: TextFieldProps(
                          decoration: InputDecoration(
                            labelText: "Search Merchant",
                            prefixIcon: Icon(Icons.search),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      // dropdownSearchDecoration:
                      //     Ui.getInputDecorationWithIcon(
                      //   hintText: '',
                      // ),
                      // showSelectedItems: true,
                      items: (filter, infiniteScrollProps) =>controller.rtnMerchantList.isNotEmpty
                          ? controller.rtnMerchantList!
                          .map((item) => item.company!)
                          .toList()
                          : [],
                      // controller.businessTypes
                      //     .map((item) => item.type!)
                      //     .toList(),
                      //
                      onChanged: (input) {
                        for (var item in controller.rtnMerchantList.value) {
                          if (item.company == input) {
                            controller.selectedMerchantID.value =
                                item.id!.toString();
                            controller.generateRtnInvoice(controller.selectedMerchantID.value);
                          }
                        }
                      },
                      selectedItem:
                      "Select Merchant"
                          .tr,
                    ),
                  ),

              controller.rtnBankList.value.isEmpty
                  ? Center(
                    child: Ui.customLoader(),
                  )
                  :  Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [

                    SizedBox(height: 20,),
                    controller.rtnBankList.isEmpty
                        ? Ui.customLoaderDialog()
                        : Container(
                      height: Get.height*.4,
                          child: GridView.count(
                                                physics: NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                crossAxisCount: 3,
                                                crossAxisSpacing: 16.0,
                                                mainAxisSpacing: 16.0,
                                                childAspectRatio: 0.65, // Adjusted for vertical content
                                                children: List.generate(controller.rtnBankList.length, (index) {
                          final data = controller.rtnBankList[index];
                          return GestureDetector(
                            onTap: () {
                              controller.bankCharge.value = data.chargeRate.toString();
                              controller.bankName.value = data.name.toString();
                              if(controller.selectedMerchantID.value == ""){
                                Get.showSnackbar(Ui.ErrorSnackBar(
                                    message: "Select a Merchant", title: 'Failed'.tr));
                              }else{
                                controller.generateRtnInvoice(controller.selectedMerchantID.value);
                              }


                            },
                            child: AnimationConfiguration.staggeredGrid(
                              position: index,
                              duration: Duration(milliseconds: 400),
                              columnCount: 3,
                              child: SlideAnimation(
                                verticalOffset: 20.0,
                                child: FadeInAnimation(
                                  child: Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: Ui.getBoxDecoration(
                                      color: controller.bankName.value == data.name ? AppColors.primaryLightColor : Colors.white,
                                      radius: 8,
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: CachedNetworkImage(
                                            imageUrl: data.logo ?? '',
                                            height: 60,
                                            width: 60,
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) => Image.asset(
                                              'assets/images/default_image.png',
                                              height: 60,
                                              width: 60,
                                              fit: BoxFit.cover,
                                            ),
                                            errorWidget: (context, url, error) => Image.asset(
                                              'assets/images/default_image.png',
                                              height: 60,
                                              width: 60,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                          data.name ?? 'Unknown Bank',
                                          maxLines: 2,
                                          textAlign: TextAlign.center,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                        ),
                                        SizedBox(height: 6),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 4,
                                            horizontal: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryColor,
                                            border: Border.all(color: Colors.black54),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            '${data.chargeRate ?? '0'}%',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                                                }),
                                              ),
                        ),
                  ],
                ),
              ),

            SizedBox(height: 20,),

            Text('This is your Distributor Code',
            style: TextStyle(fontWeight: FontWeight.bold),),
                Text('Use this Code for next procedures'),

              SizedBox(height: 20,),

              Container(
                height: Get.height*.05,
                width: Get.width*.4,
                decoration: BoxDecoration(
                  border: Border.all(
                      color: Colors.black54, width: 1),

                  color: Colors.white,
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Center(
                    child: Text(
                      controller.invoiceId.value,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              InkWell(
                onTap: (){
                  if(controller.invoiceId.value == ""){
                    Get.showSnackbar(Ui.ErrorSnackBar(
                        message: "Select Merchant From Dropdown", title: 'Failed'.tr));
                  }else{
                    if(controller.bankName.value == ""){
                      Get.showSnackbar(Ui.ErrorSnackBar(
                          message: "Select a Bank", title: 'Failed'.tr));
                    }else{
                      Get.toNamed(Routes.RTN_PREVIEW);
                    }

                  }

                },
                child: Container(
                  height: Get.height*.05,
                  width: Get.width*.5,
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: Colors.black54, width: 1),

                    color: Colors.white,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Center(
                      child: Text(
                        "How To Proceed".tr,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      }),
    );
  }
}
