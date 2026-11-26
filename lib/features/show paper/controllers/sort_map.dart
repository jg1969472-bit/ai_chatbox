

import 'package:ai_chatbox/core/services/cnd_service.dart';

import 'package:flutter/material.dart';


class SortMap extends ChangeNotifier {
  SortMap() {
    jasonMap();
  }

  Map? mainMap;
  List? paperset;
  String? papersImageFolderPath;

  Future<void> jasonMap() async {
    final Map data = await UpdateManifest().manifestUpdate();
    mainMap = data;
    
    notifyListeners();
  }

  
}
