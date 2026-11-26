import 'dart:convert';

import 'package:ai_chatbox/core/services/constants.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:http/http.dart' as http;

class UpdateManifest {
  Box get _box => Hive.box("manifest_box");
  String? get savedEtag => _box.get("manifest_etag_key");
  Map? get cachedManifest => _box.get("manifest_key");

  Future manifestUpdate() async {
    final savedManifest = cachedManifest;
    final etag = savedEtag;
    final url = Uri.parse("${Url.baseUrl}/manifest.json");

    final headers = (etag != null && savedManifest != null)
        ? {'If-None-Match': etag}
        : <String, String>{};

    try {
      final response = await http
          .get(url, headers: headers)
          .timeout(const Duration(seconds: 8));

      if (response.statusCode == 304 && savedManifest != null) {
        print("load from hive");
        return savedManifest;
      }

      if (response.statusCode == 200) {
        final decodedManifest = jsonDecode(response.body) as Map;
        await _box.put("manifest_key", decodedManifest);

        final newEtag = response.headers['etag'];
       
        if (newEtag != null) {
          await _box.put("manifest_etag_key", newEtag);
        }
        print("download");
        return decodedManifest;
      }
    } catch (_) {
      if (savedManifest != null) {
       print("load from hive 2");
        return savedManifest;
      }
      rethrow;
    }

    if (savedManifest != null) {
      print("load from hive 3");
      return savedManifest;
    }
    throw Exception('Failed to load manifest and no local cache exists.');
  }
}