import 'dart:io';
import 'package:flutter/services.dart';

class StorageService {
  static const MethodChannel _channel = MethodChannel(
    'image_editor/media_store',
  );

  Future<void> saveImage(File file) async {
    final Uint8List bytes = await file.readAsBytes();

    await _channel.invokeMethod('saveImageToGallery', {
      'bytes': bytes,
      'name': 'resized_${DateTime.now().millisecondsSinceEpoch}.jpg',
    });
  }
}
