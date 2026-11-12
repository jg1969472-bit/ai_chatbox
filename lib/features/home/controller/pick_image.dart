import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

class PickImages {
  Future<List<Uint8List>> pickImage() async {
    final result = await FilePicker.pickFiles(
      type: FileType.image,
    );

    if (result.isEmpty ) return [];
    

     final pickedImages = await Future.wait(
      result.map((file) => file.readAsBytes()),
    );
    
    return pickedImages;
  }
}
