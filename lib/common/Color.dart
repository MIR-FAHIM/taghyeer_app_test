import 'package:flutter/material.dart';

class AppColors {
  static final primaryColor = AppColors.themeAppColor;
  static final primaryLightColor = Color.fromARGB(255, 247, 235, 252);
  static final backgroundColor =HexColor("#f5f9fc");
  static final SecondbackgroundColor = Color(0xFFE5E5E5);
  static final homeTextColor1 = Color(0xFF404040);
  static final homeTextColor2 = Color(0xFF262626);
  static final homeTextColor3 = Color(0xFF7D7D7D);
  static final redTextColor = Color(0xFFE03131);
  static final greenTextColor = Color(0xFF2F9E44);
  static final ThirdColor = Color(0xFF00AEF0);
  static final homeCardBg = Color(0xFFF6F8F6);
  static final SectionCardBg = Color.fromARGB(255, 230, 230, 230);
  static final tableRowColor = Color(0xFFF2F3F3);
  static final SectionHighLightCardBg = Color.fromARGB(255, 202, 201, 201);
  static final primarydeepLightColor = Color(0xFFEBCEFF);
  static final themeAppColor = HexColor("#023BAA");
}

class HexColor extends Color {
  static int _getColorFromHex(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    return int.parse(hexColor, radix: 16);
  }

  HexColor(final String hexColor) : super(_getColorFromHex(hexColor));
}
