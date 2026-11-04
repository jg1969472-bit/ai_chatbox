import "package:ai_chatbox/utilise/constants/colors/color.dart";
import "package:flutter/material.dart";

class MAppTheme{
  MAppTheme._();

  static  ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: MAppcolors.primarylight

  );
  static  ThemeData darkTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: MAppcolors.primarydark

  );
}