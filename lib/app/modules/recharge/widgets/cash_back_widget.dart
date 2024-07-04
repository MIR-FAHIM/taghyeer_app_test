import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/recharge/controllers/recharge_controller.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/common/ui.dart';

class CashBackPackageWidget extends GetWidget<RechargeController> {
  final _size = Get.size;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.cashBackOfferLoaded.isTrue) {
        if (controller.cashBackOffer.value.result == 'success') {
          return SingleChildScrollView(
            child: Column(
              children: List.generate(controller.cashBackOffer.value.data!.length, (index) {
                return GestureDetector(
                  onTap: () {
                    var opa = simOparetor(index);

                    print(controller.simOperator.value);

                    print(opa);

                    controller.amountController.value.text = controller.cashBackOffer.value.data![index].offerAmount!.toString();
                    controller.cashBackPackageName.value = controller.cashBackOffer.value.data![index].packageName!;

                    controller.cashBackValidaity.value = controller.cashBackOffer.value.data![index].packageValidity!;

                    controller.cashBackAmount.value = controller.cashBackOffer.value.data![index].cashbackAmount!.toString();
                    // controller.cashBackOfferfound.value =
                    //     controller.cashBackOffer.value.data![index];
                    controller.getCommission();
                    // if (controller.rechargeNumber.value.length == 11 &&
                    //     controller.simOperator.value == opa) {
                    //   Get.toNamed(Routes.RECHARGEPIN);
                    // } else {
                    //   Get.showSnackbar(Ui.ErrorSnackBar(
                    //       message: 'Please provide valid phone number'.tr,
                    //       title: 'Error'.tr));
                    // }
                  },
                  child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 88,
                        width: _size.width,
                        decoration: Ui.getBoxDecoration(color: Colors.white, radius: 10),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 13.0, bottom: 6, left: 15, right: 10),
                          child: Column(
                            // mainAxisAlignment:
                            //     MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(
                                        'assets/recharge/cash.png',
                                        height: 20,
                                        width: 20,
                                      ),
                                      SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        controller.cashBackOffer.value.data![index].packageName!,
                                        maxLines: 2,
                                      ),
                                    ],
                                  ),
                                  Logo(index),
                                ],
                              ),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 2,
                                  ),
                                  Image.asset(
                                    'assets/icons/price.png',
                                    height: 16,
                                    width: 16,
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Expanded(
                                    child: Text(
                                      controller.cashBackOffer.value.data![index].cashbackAmount!.toString() + "Tk Cash Back",
                                      maxLines: 2,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 2, left: 22),
                                        child: Text(
                                          'Expiration:'.tr,
                                          style: TextStyle(color: AppColors.homeTextColor3, fontSize: 14),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        controller.cashBackOffer.value.data![index].packageValidity!,
                                        style: TextStyle(color: AppColors.homeTextColor3, fontSize: 13),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    child: Row(
                                      children: [
                                        Text(
                                          '৳ ${controller.cashBackOffer.value.data![index].offerAmount!.toString()}',
                                          style: TextStyle(color: AppColors.primaryColor, fontSize: 16, fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(
                                          width: 4,
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          color: AppColors.themeAppColor,
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              // Row(
                              //   children: [
                              //     Icon(
                              //       Icons.access_time_sharp,
                              //       color: AppColors.themeAppColor,
                              //     ),
                              //     SizedBox(
                              //       width: 4,
                              //     ),
                              //     Text(controller.cashBackOffer.value
                              //         .data![index].packageValidity!),
                              //   ],
                              // ),
                              // Container(
                              //   decoration: Ui.getBoxDecoration(
                              //       color: AppColors.themeAppColor, radius: 8),
                              //   child: Padding(
                              //     padding: const EdgeInsets.only(
                              //         left: 8.0, right: 8, top: 4, bottom: 4),
                              //     child: Text(
                              //       '৳' +
                              //           controller.cashBackOffer.value
                              //               .data![index].offerAmount!
                              //               .toString(),
                              //       style: TextStyle(color: Colors.white),
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      )),
                );
              }),
            ),
          );
        } else {
          return Container(
            height: _size.width,
            child: Center(
              child: Text('No Offer Avilable'),
            ),
          );
        }
      } else {
        return Container(
          height: _size.width,
          child: Center(
            child: Ui.customLoader(),
          ),
        );
      }
    });
  }

  Container Logo(int index) {
    var gp = "assets/sim/gp.png";
    var airtel = "assets/sim/art.png";
    var banglalink = "assets/sim/bl.png";
    var robi = "assets/sim/robi.png";
    var teletalk = "assets/sim/teletalk.png";

    var operator = controller.cashBackOffer.value.data![index].operatorName!;

    dynamic Operator() {
      if (operator == "Grameen phone") {
        return gp;
      } else if (operator == "Airtel") {
        return airtel;
      } else if (operator == "Banglalink") {
        return banglalink;
      } else if (operator == "Robi") {
        return robi;
      } else if (operator == "Teletalk") {
        return teletalk;
      } else
        return gp;
    }

    var _operatorImage = Operator();

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Image.asset(
          _operatorImage,
          height: 15,
          width: 15,
        ),
      ),
    );
  }

  simOparetor(int index) {
    var operator = controller.cashBackOffer.value.data![index].operatorName!;
    if (operator == "Grameen phone") {
      return "1";
    } else if (operator == "Banglalink") {
      return "2";
    } else if (operator == "Airtel") {
      return "3";
    } else if (operator == "Robi") {
      return "4";
    } else if (operator == "Teletalk") {
      return "5";
    } else
      return "0";
  }
}
