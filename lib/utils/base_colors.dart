import 'package:flutter/material.dart';

class BaseColors {
  static const Color splashBackgroundColor = Color(0xfff0f6ff);
  static const Color primaryColor = Color(0xff0c204d);
  static const Color textfieldBorderColor = Color(0xffE5E7EB);
  static const Color tertiaryColor = Color(0xffE67918);
  static const Color extraLightBlue = Color(0xffF1F8FF);
  static const Color secondaryColor = Color(0xff3B63EC);
  static const Color btnTxtGreenColor = Color(0xff2D7344);
  static const Color textGreenColor = Color(0xff4EC75E);
  static const Color btnGreenColor = Color(0xffD0F0DB);
  static const Color containerColor = Color(0xffF1F7FF);

  static const Color primaryTextColor = Color(0xff0D204D);
  static const Color selectColor = Color(0xff0D38CC);
  static const Color secondaryTextColor = Color(0xff414B5A);
  static const Color lightBlackColor = Color(0xff333333);
  static const Color borderColor = Color(0xff9DA4B1);
  static const Color orangeColor = Color(0xffE67918);
  static const Color redColor = Color(0xffE51A1A);

  static const Color scaffoldBlurColor = Color(0xffA5C348);
  static const Color scaffoldBlurColor2 = Color(0xff449843);
  static const Color primaryColorLight = Color(0xffD1DF6E);
  static const Color primaryColorDark = Color(0xff7AA821);
  static const Color primaryColorExtraDark = Color(0xff449843);
  static const Color btnColor = Color(0xff80AC26);
  static const Color blueGreenColor = Color(0xff00A873);
  static const Color primaryColorExtraLight = Color(0xffF0F9D6);
  static const Color greyColorLight = Color(0xffB4B4B4);
  static const Color greyColorLight2 = Color(0xffDEDEDE);
  static const Color greyColorExtraLight = Color(0xffEEEEEE);
  static const Color greyColorDark = Color(0xff888888);
  static const Color borderGrey = Color(0xffDFDFDF);
  static const Color oldGreenColor = Color(0xff217E50);
  static const Color middleCardColor = Color(0xff609747);
  static const Color backCardColor = Color(0xffe8eed0);
  static const Color drawerIconColor = Color(0xff217E50);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color darkGreenColor = Color(0xff65762D);
  static const Color popUpGreen = Color(0xff313C0B);
  static const Color chatContainerBgColor = Color(0xffF2F7FB);
  static const Color chatTextFieldColor = Color(0xffF3F6F6);
  static const Color dialogueBehindColor = Color(0xffc7e0c7);

  // Gradient
  static LinearGradient gradient = const LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primaryColorDark, primaryColorLight],
  );
  static LinearGradient scaffoldGradient = const LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xfff0f6ff), Color(0xfff7f7f8)],
  );
  static LinearGradient verticalGradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryColorLight, primaryColorExtraLight],
  );
  static LinearGradient verticalLightGreenGradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [white, primaryColorLight],
  );

  // static LinearGradient reverseGradient = const LinearGradient(
  //   begin: Alignment.centerLeft,
  //   end: Alignment.centerRight,
  //   colors: [
  //     primaryColorDark,
  //     primaryColorLight,
  //   ],
  // );

  //blakishOverlay

  // Gradient
  static LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.black.withValues(alpha: 0.1),
      Colors.black.withValues(alpha: 0.5),
      Colors.black,
    ],
  );
}
