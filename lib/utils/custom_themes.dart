import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:weather_finder/constants/global.dart';

class CustomThemes {
  static final lightTheme = ThemeData(
    fontFamily: "poppin",
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Vx.gray800,
    cardColor: Colors.white,
    iconTheme: const IconThemeData(color: Vx.gray600),
  );
  static final darkTheme = ThemeData(
    fontFamily: "poppin",
    scaffoldBackgroundColor: Global.bgColor,
    primaryColor: Colors.white,
    cardColor: Global.bgColor.withOpacity(0.6),
    iconTheme: const IconThemeData(color: Colors.white),
  );
}
