import "package:ai_chatbox/utilise/constants/color.dart";
import "package:ai_chatbox/utilise/theme/input_theme.dart";
import "package:ai_chatbox/utilise/theme/texttheme.dart";
import "package:flutter/material.dart";

class MAppTheme {
  MAppTheme._();

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: MAppcolors.primarydark,
    textTheme: MAppTextTheme.textTheme,
    scaffoldBackgroundColor: MAppcolors.primarylight,
    inputDecorationTheme: MInputTheme.lightInputDecorationTheme,
  );
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: MAppcolors.primarylight,
    textTheme: MAppTextTheme.textTheme,
    scaffoldBackgroundColor: MAppcolors.primarydark,
    inputDecorationTheme: MInputTheme.darkInputDecorationTheme,
  );
}
