import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/common/Color.dart';

class DrawerLinkWidget extends StatelessWidget {
  final String? icon;
  final String? text;
  final ValueChanged<void>? onTap;
  const DrawerLinkWidget({
    Key? key,
    this.icon,
    this.text,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap!('');
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        child: Row(
          children: [
            Image(
              color: AppColors.themeAppColor,
              image: AssetImage(icon!),
              height: 25,
              width: 25,
            ),
            icon != null
                ? Container(
                    margin: EdgeInsets.symmetric(horizontal: 12),
                    width: 1,
                    height: 28,
                    color: Get.theme.dividerColor.withOpacity(0.2),
                  )
                : Wrap(),
            Expanded(
              child: Text(text!.tr, style: Get.textTheme.bodyMedium!.merge(TextStyle(fontSize: 16))),
            ),
          ],
        ),
      ),
    );
  }
}
