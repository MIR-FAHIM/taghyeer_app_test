import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/common/custom_data.dart';

class BlockButtonWidget extends StatelessWidget {
  const BlockButtonWidget({Key? key, this.color, this.text, this.width, this.radius, this.onPressed, this.height}) : super(key: key);

  final Color? color;
  final Widget? text;
  final double? radius;
  final double? width;
  final double? height;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? size.width * .12,
      width: width ?? size.width * .8,
      decoration: this.onPressed != null
          ? BoxDecoration(
              // boxShadow: [
              //   BoxShadow(color: this.color!.withOpacity(0.3), blurRadius: 10, offset: Offset(0, 5)),
              //   BoxShadow(color: this.color!.withOpacity(0.2), blurRadius: 10, offset: Offset(0, 3))
              // ],
              // borderRadius: BorderRadius.all(Radius.circular(20)),
            )
          : null,
      child: MaterialButton(
        onPressed: this.onPressed,
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        color: this.color,
        disabledElevation: 0,
        disabledColor: Get.theme.focusColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius ?? 10)),
        child: this.text,
        elevation: 0,
      ),
    );
  }
}
