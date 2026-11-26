import 'dart:convert';

import 'package:ai_chatbox/core/services/constants.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class Showpapers extends ChangeNotifier{

  Future<List> downloadSetJson( String setJsonPath) async {
    final setJsonPathComplete = "${Url.baseUrl}/$setJsonPath/sdata.json";
    
   

    try {
      final paperList = await http.get(Uri.parse(setJsonPathComplete));
      final paperListDecoded = jsonDecode(paperList.body);
      
      return paperListDecoded;
     
    } catch (e) {
      print(e);
      return [];
    }
  }
}