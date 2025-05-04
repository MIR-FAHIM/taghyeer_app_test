import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/bank_information/controllers/bank_information_controller.dart';
import 'package:paystation/app/modules/bank_information/widgets/bank.dart';
import 'package:paystation/app/modules/bank_information/widgets/mobile_bank.dart';
import 'package:paystation/app/modules/benificiary/controller/benificiary_controller.dart';
import 'package:paystation/app/modules/benificiary/view/add_benificary.dart';
import 'package:paystation/app/modules/benificiary/view/my_benificiary_list.dart';
import 'package:paystation/app/modules/global_widgets/block_button_widget.dart';
import 'package:paystation/app/modules/global_widgets/main_drawer_widget.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';


class BenificiaryTabBar extends GetView<BenificiaryController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        endDrawer: MainDrawerWidget(),
        appBar: PreferredSize(
          preferredSize: Size(65, 65),
          child: AppBar(
            backgroundColor: AppColors.themeAppColor,
            centerTitle: true,
            title: Text('Benificiary'.tr),
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios),
              onPressed: () => Get.back(),
            ),
            elevation: 0,
            actions: [
              IconButton(
                  onPressed: () {
                    Get.toNamed(Routes.Notification_View);
                  },
                  icon: Icon(
                    CupertinoIcons.bell,
                    color: Colors.white70,
                  )),
              // IconButton(
              //     onPressed: () => {Scaffold.of(context).openEndDrawer()},
              //     icon: Icon(
              //       Icons.menu,
              //       color: Colors.white70,
              //     )),
            ],
          ),
        ),
        body:

             SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DefaultTabController(
                      length: 2,
                      child: SafeArea(
                        child: Container(
                          color: AppColors.backgroundColor,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: TabBar(
                                        onTap: (i){
                                          if(i == 0){

                                          }
                                        },
                                        indicatorColor: AppColors.themeAppColor,
                                        labelColor: Colors.black,
                                        unselectedLabelColor: Colors.black,
                                        isScrollable: true,
                                        labelStyle: TextStyle(
                                            fontSize: 18, fontWeight: FontWeight.w600),
                                        unselectedLabelStyle: TextStyle(
                                            fontSize: 14, fontWeight: FontWeight.w400),
                                        tabs: [
                                          Tab(
                                            text: 'My Benificiary',
                                          ),
                                          Tab(
                                            text: 'Add Benificiary',
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Expanded(child: Container())
                                  ],
                                ),
                              ),
                              Container(
                                height: Get.height*.8,
                                child: TabBarView(children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 10.0),
                                    child: MyBenificiaryList(),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 10.0),
                                    child: AddBenificiary(),
                                  ),
                                ]),
                              ),
                            ],
                          ),
                        ),
                      )),

                  SizedBox(
                    height: 20,
                  ),

                ],
              ),
            ),

        );
  }
}
