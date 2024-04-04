
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:paystation/app/modules/EMI/controller/emi_controller.dart';
import 'package:paystation/app/modules/EMI/view/widget/sub_result.dart';

import 'line_separator.dart';
import 'main_result.dart';


class MathResults extends StatelessWidget {
  MathResults({Key? key}) : super(key: key);

  final calculatorCtrl = Get.find<EMIController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
      children: [
        // SubResult(text: '${calculatorCtrl.firstNumber}'),
        // SubResult(text: '${calculatorCtrl.operator}'),
        // SubResult(text: '${calculatorCtrl.secondNumber}'),
        // LineSeparator(),
        MainResultText(text: '${calculatorCtrl.mathResult}'),
      ],
    ));
  }
}