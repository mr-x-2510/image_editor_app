import 'dart:io';
import 'package:image/image.dart' as img;

class CompressionService {
  File compress({required File input, required int quality}) {
    final bytes = input.readAsBytesSync();
    final image = img.decodeImage(bytes)!;

    final compressedBytes = img.encodeJpg(image, quality: quality);

    final File outFile = File(
      '${input.parent.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );

    outFile.writeAsBytesSync(compressedBytes);
    return outFile;
  }
}
