import 'dart:io';
import 'package:image/image.dart' as img;

class DimensionService {
  img.Image resize({
    required img.Image source,
    required int width,
    required int height,
  }) {
    return img.copyResize(
      source,
      width: width,
      height: height,
      interpolation: img.Interpolation.cubic,
    );
  }

  img.Image decode(File file) {
    return img.decodeImage(file.readAsBytesSync())!;
  }

  List<int> encode(img.Image image) {
    return img.encodeJpg(image, quality: 95);
  }
}
