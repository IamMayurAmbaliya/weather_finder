import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class Global {
  Global._();
  static final Global global = Global._();

  static const bgColor = Color(0xff202125);
  static const cardColor = Color(0xff57A0ED);
  static const dividerColor = Vx.gray200;
  static const textColor = Vx.gray800;

  static const String degree = "°";
  static const String apiKey = "Your API Key here";
}
