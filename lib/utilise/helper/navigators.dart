import 'package:flutter/material.dart';

class Navigatorss {
  

  static Future<T?> push<T>(BuildContext context, Widget page) {
    return Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }
}