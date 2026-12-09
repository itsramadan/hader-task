import 'package:flutter/material.dart';

abstract class Styles {
  static const Color PRIMARY_COLOR = Color(0xfff10b8e);
  static const Color HIGHLIGHT_COLOR = Color(0xfffdf1f1);
  static const Color SCAFFOLD_COLOR = Color(0xFFf4f4f4);
  static const Color BORDER_COLOR = Color(0xFFE6E6E5);
  static const Color GREY_TEXT_COLOR = Color(0xff807E7E);
  static const Color BLACK_TEXT_COLOR = Color(0xff1E1E1B);
  static const Color GREEN_TEXT_COLOR = Color(0xff32A071);
  static const Color RED_TEXT_COLOR = Color(0xffC8102E);

  static const Color GREY_COLOR = Color(0xff989895);
  static const Color LIGHT_GREY_BORDER = Color(0XFFF5F5F5);
  static const Color DARK_GREY_COLOR = Color(0xff4B4B49);
  static const Color WHITE_COLOR = Color(0xffFFFFFF);
  static const Color BLACK_COLOR = Color(0xff000000);
  static const Color RED_COLOR = Color(0xffD92626);

  // Cards & outlines
  static const Color CARD_BORDER_COLOR = Color(0xffEEF4EF);
  static const Color OUTLINE_BORDER_COLOR = Color(0xffECCABD);

  // Task status colors
  static const Color OVERDUE_COLOR = Color(0xffB5482F);
  static const Color OVERDUE_BG_COLOR = Color(0xffFAEAE5);
  static const Color TODAY_COLOR = Color(0xff9A6F22);
  static const Color TODAY_BG_COLOR = Color(0xffF6EFDC);
  static const Color TASK_LIGHT_BG_COLOR = Color(0xffEEF4EF);

  static const SCREEN_PADDING = const EdgeInsets.symmetric(horizontal: 16, vertical: 20);
  static const HORIZONTAL_PADDING = const EdgeInsets.symmetric(horizontal: 16, vertical: 20);
  static const VERTICAL_PADDING = const EdgeInsets.symmetric(horizontal: 16, vertical: 20);

  static const String FONT_EN = 'en';
  static const String FONT_AR = 'ar';
  static BorderRadius borderRadius = BorderRadius.circular(10.0);

  static final Widget logo = Image.asset(
    'assets/images/logo.png',
    height: 190.0,
    width: 250.0,
    fit: BoxFit.contain,
  );
  static final Widget splash = Image.asset(
    'assets/splash.png',
    height: 158.0,
    width: 180.0,
  );

  static Widget divider({double? ver, double? hor, double? thickness}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hor ?? 0, vertical: ver ?? 0),
      child: Divider(color: Colors.grey[300], thickness: thickness ?? 0.5, height: 4),
    );
  }
}