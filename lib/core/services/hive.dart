
import 'package:hive/hive.dart';

class ManifestHive{
  
static const String _manifestBox = "manifest_box";
static const String _manifestkey = "manifest_key";
static const String _etagKey = "manifest_etag_key";

static Future<void> intit()async{
  await Hive.openBox(_manifestBox);
}

Box get _box  => Hive.box(_manifestBox);

}