import 'dart:convert';

import 'package:ai_chatbox/core/services/constants.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;

class Showpapers extends ChangeNotifier {
  Future<List<dynamic>> downloadSetJson(
    String setJsonPath,
    String setId,
  ) async {
    final setJsonPathCompleteUrl = "${Url.baseUrl}/$setJsonPath/sdata.json";
    final box = Hive.lazyBox('set_sdata');
    final String? savedJson = await box.get("${setId}_json");
    final String? savedEtag = await box.get("${setId}_etag");
    final headers = savedEtag == null
        ? <String, String>{}
        : <String, String>{'If-None-Match': savedEtag};

    try {
      final paperList = await http.get(
        Uri.parse(setJsonPathCompleteUrl),
        headers: headers,
      );

      if (paperList.statusCode == 304 && savedJson != null) {
        return _decodePaperList(savedJson);
      }
      if (paperList.statusCode == 200) {
        final decodedPaperList = _decodePaperList(paperList.body);
        await box.put('${setId}_json', paperList.body);
        final newEtag = paperList.headers['etag'];
        if (newEtag != null) {
          await box.put('${setId}_etag', newEtag);
        } else {
          await box.delete('${setId}_etag');
        }
        return decodedPaperList;
      }
    } catch (_) {
      if (savedJson != null) {
        return _decodePaperList(savedJson);
      }
      rethrow;
    }

    if (savedJson != null) {
      return _decodePaperList(savedJson);
    }
    throw Exception('Failed to load manifest and no local cache exists.');
  }

  List<dynamic> _decodePaperList(String json) {
    final decoded = jsonDecode(json);
    if (decoded is List) {
      return decoded;
    }
    throw const FormatException('Expected the paper data to be a JSON list.');
  }
}
