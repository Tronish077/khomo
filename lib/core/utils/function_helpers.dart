import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class FunctionHelpers {
  Future<List<File>> compressImages(List<XFile> images) async {
    final List<File> compressedFiles = [];
    final tempDir = await getTemporaryDirectory();
    for (final image in images) {
      final targetPath ='${tempDir.path}/${const Uuid().v4()}.jpg';

      final compressedFile = await FlutterImageCompress.compressAndGetFile(
        image.path,
        targetPath,
        quality: 80,
      );      

      if (compressedFile != null) {
        compressedFiles.add(
          File(compressedFile.path),
        );
      }
    }


    return compressedFiles;
  }

}