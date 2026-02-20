import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../services/dimension_service.dart';

class ImageProcessController {
  final DimensionService dimensionService;

  ImageProcessController(this.dimensionService);

  Future<File> resizeImage({
    required File input,
    required int width,
    required int height,
  }) async {
    final decoded = dimensionService.decode(input);
    final resized = dimensionService.resize(
      source: decoded,
      width: width,
      height: height,
    );
    final bytes = dimensionService.encode(resized);

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/resized.jpg');
    return file.writeAsBytes(bytes);
  }
}
