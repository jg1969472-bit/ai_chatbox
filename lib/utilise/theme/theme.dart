import "package:ai_chatbox/utilise/constants/color.dart";
import "package:ai_chatbox/utilise/constants/texttheme.dart";
import "package:flutter/material.dart";

class MAppTheme{
  MAppTheme._();

  static  ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: MAppcolors.primarydark,
    textTheme: MAppTextTheme.textTheme,
    scaffoldBackgroundColor: MAppcolors.primarylight

  );
  static  ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: MAppcolors.primarylight,
     textTheme: MAppTextTheme.textTheme,
    scaffoldBackgroundColor:  MAppcolors.primarydark

  );
}