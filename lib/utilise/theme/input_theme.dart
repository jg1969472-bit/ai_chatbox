import 'package:ai_chatbox/utilise/constants/color.dart';
import 'package:ai_chatbox/utilise/constants/sizes.dart';
import 'package:flutter/material.dart';

class MInputTheme {
  MInputTheme._();

  static final InputDecorationTheme lightInputDecorationTheme =
      InputDecorationTheme(
   enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(MAppSizes.rsm),
    borderSide: BorderSide(
       color: MAppcolors.primarydark,
       width: MAppSizes.bvm
    )
   ),
   focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(MAppSizes.rsm),
    borderSide: BorderSide(
       color: MAppcolors.primarydark,
       width: MAppSizes.bvm
    )
   ),

  );
  static final InputDecorationTheme darkInputDecorationTheme =
      InputDecorationTheme(
   enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(MAppSizes.rsm),
    borderSide: BorderSide(
       color: MAppcolors.primarydark,
       width: MAppSizes.bvm
    )
   ),
   focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(MAppSizes.rsm),
    borderSide: BorderSide(
       color: MAppcolors.primarydark,
       width: MAppSizes.bvm
    )
   ),

  );

  
  
  }

