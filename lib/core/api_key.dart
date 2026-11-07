import 'dart:convert';
import 'package:flutter/services.dart';

class Secrets {
  static String key = "";
  static Future<void> load() async {
    var file = await rootBundle.loadString('assets/secrets.json');
    var jsonFile = jsonDecode(file);
    key = jsonFile["GOOGLE_API_KEY"];
  }
}