import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:weather_finder/constants/global.dart';

class CustomThemes {
  static final lightTheme = ThemeData(
    cardColor: Colors.white,
    fontFamily: "poppins",
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Vx.gray800,
    iconTheme: const IconThemeData(color: Vx.gray600),
  );
  static final darkTheme = ThemeData(
    cardColor: Global.bgColor.withOpacity(0.6),
    fontFamily: "poppins",
    scaffoldBackgroundColor: Global.bgColor,
    primaryColor: Colors.white,
    iconTheme: const IconThemeData(color: Colors.white),
  );
}
