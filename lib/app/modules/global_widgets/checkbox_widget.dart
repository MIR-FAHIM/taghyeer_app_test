import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/common/Color.dart';

class CheckBoxWidget extends StatelessWidget {
  final title;

  CheckBoxWidget({this.title = ''});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 15,
          width: 15,
          color: AppColors.themeAppColor,
        ),
        SizedBox(
          width: 10,
        ),
        Text(
          title,
          style: TextStyle(
            color: Colors.black,
          ),
        )
      ],
    ).paddingSymmetric(vertical: 5, horizontal: 20);
  }
}
