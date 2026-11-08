import 'package:flutter/material.dart';
class Listviewscroller{

 static void scrollToBottom( ScrollController scrollController) {

    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }
}
