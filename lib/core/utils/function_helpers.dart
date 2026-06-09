import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';

class FunctionHelpers {
  Future<List<File>> compressImages(List<XFile> images) async {
    final List<File> compressedFiles = [];

    for (final image in images) {
      final compressedFile =
          await FlutterImageCompress.compressAndGetFile(
        image.path,
        '${image.path}_compressed.jpg',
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