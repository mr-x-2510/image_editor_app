import 'dart:io';
import 'package:image/image.dart' as img;

enum ImageFormat { jpg, png }

class FormatService {
  File convert({required File input, required ImageFormat format}) {
    switch (format) {
      case ImageFormat.jpg:
        return _convertJpg(input);

      case ImageFormat.png:
        return _convertPng(input);
    }
  }

  File _convertJpg(File input) {
    final bytes = input.readAsBytesSync();
    final image = img.decodeImage(bytes)!;

    final encoded = img.encodeJpg(image, quality: 90);

    final outFile = File(
      '${input.parent.path}/converted_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );

    outFile.writeAsBytesSync(encoded);
    return outFile;
  }

  File _convertPng(File input) {
    final bytes = input.readAsBytesSync();
    final image = img.decodeImage(bytes)!;

    final encoded = img.encodePng(image);

    final outFile = File(
      '${input.parent.path}/converted_${DateTime.now().millisecondsSinceEpoch}.png',
    );

    outFile.writeAsBytesSync(encoded);
    return outFile;
  }
}
