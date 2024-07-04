// import 'dart:html';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:paystation/common/Color.dart';

class AmountWidget extends StatelessWidget {
  final image;
  final amount;
  final colors;
  final title;
  final padding;
  AmountWidget({this.image, this.amount, this.colors, this.title, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.blue,
      width: 165,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            width: 65,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image(
                  height: 25,
                  width: 25,
                  image: AssetImage(image),
                  color: colors,
                ),
                SizedBox(
                  height: double.parse(padding),
                ),
                Text(title,
                    maxLines: 1,
                    style: TextStyle(overflow: TextOverflow.ellipsis, fontSize: 9, color: AppColors.homeTextColor3, fontWeight: FontWeight.w500))
              ],
            ),
          ),
          // SizedBox(
          //   width: 5,
          // ),
          Container(
              width: 100,
              decoration:  BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.themeAppColor,
                    width: 1.0,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        amount,
                        style:  TextStyle(
                          fontSize: 18,
                          color: AppColors.themeAppColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                    ),
                     Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.themeAppColor,
                      size: 16,
                    ),
                  ],
                ),
              )),

          // Text.rich(
          //   TextSpan(
          //     text: amount,
          //     style: TextStyle(
          //       fontSize: 22,
          //       color: AppColors.themeAppColor,
          //       decoration: TextDecoration.underline,
          //     ),
          //     children: <TextSpan>[
          //       TextSpan(
          //           text: '>',
          //           style: TextStyle(
          //             decoration: TextDecoration.underline,
          //             color: AppColors.themeAppColor,
          //           )),
          //       // can add more TextSpans here...
          //     ],
          //   ),
          // )
        ],
      ),
    );
  }
}
