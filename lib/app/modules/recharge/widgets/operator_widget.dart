import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/icon_model.dart';
import 'package:paystation/app/models/operator_model.dart';
import 'package:paystation/app/modules/recharge/controllers/recharge_controller.dart';

import 'package:paystation/app/modules/recharge/widgets/ssquare_card_widget.dart';
import 'package:paystation/common/Color.dart';

class OperatorOptionsWidget extends GetView<RechargeController> {
  OperatorOptionsWidget({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: Get.height * .22,
      decoration: BoxDecoration(
        color: Get.theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30), topRight: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
            const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Choose Operator',
                  style: TextStyle(
                    color: Get.theme.textTheme.bodyMedium!.color,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // InkWell(
                //   onTap: () {
                //     Get.back();
                //   },
                //   child: Text(
                //     'Cancel',
                //     style: TextStyle(
                //       color: Get.theme.primaryColor,
                //       fontSize: 16,
                //       fontWeight: FontWeight.bold,
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Text(
              'Choose the current operator for this number.',
              style: TextStyle(
                color: Get.theme.disabledColor.withOpacity(0.7),
                fontSize: 14,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
            child: Obx(() {
              return GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  primary: false,
                  shrinkWrap: true,
                  crossAxisCount: 5,
                  crossAxisSpacing: 3.0,
                  mainAxisSpacing: 2.0,
                  childAspectRatio: .77,
                  children: List.generate(operatorLogos.length,
                          (index) {
                        print("my data is ${operatorLogos.length}");
                        //controller.iconButtonData.removeWhere((element) => !element.isAuth!);

                        return GestureDetector(
                          onTap: () {
                            controller.selectedOperator.value = index;
                            controller.simOperatorLogo.value =
                            operatorLogos[index].logo!;
                            controller.simOperator.value =
                                operatorLogos[index].id!.toString();
                            controller
                                .getOfferList(controller.simOperator.value);
                          },
                          child: SquareCard(
                            width: 40,
                            aspectRetio: 1,
                            image: operatorLogos[index].logo,
                            allpadding: 0.0,
                            cardColor: controller.selectedOperator.value == index
                                ? AppColors.primaryLightColor
                                : Colors.white,
                            textColor: Get.theme.primaryColor,
                            name: operatorLogos[index].name!.tr,
                          ),
                        );
                      }));
            }),
          ),
        ],
      ),
    );
  }
}
