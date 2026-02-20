import 'dart:io';
import 'package:flutter/material.dart';
import '../../services/image_picker_service.dart';
import '../../services/compression_service.dart';
import '../../services/storage_service.dart';
import 'compress_state.dart';

class CompressViewModel extends ChangeNotifier {
  final ImagePickerService pickerService;
  final CompressionService compressionService;
  final StorageService storageService;

  CompressState _state = CompressState();
  CompressState get state => _state;

  CompressViewModel(
    this.pickerService,
    this.compressionService,
    this.storageService,
  );

  Future<void> pickImage() async {
    final File? file = await pickerService.pickFromGallery();
    if (file == null) return;

    _state = _state.copyWith(
      original: file,
      output: null,
      originalBytes: await file.length(),
      compressedBytes: null,
    );
    notifyListeners();
  }

  void updateQuality(double value) {
    _state = _state.copyWith(quality: _mapSliderToQuality(value));
    notifyListeners();
  }

  Future<void> compress() async {
    if (_state.original == null) return;

    _state = _state.copyWith(loading: true);
    notifyListeners();

    final File result = compressionService.compress(
      input: _state.original!,
      quality: _state.quality,
    );

    final int compressedSize = await result.length();

    _state = _state.copyWith(
      output: result,
      compressedBytes: compressedSize,
      loading: false,
    );
    notifyListeners();
  }

  Future<void> save() async {
    if (_state.output == null) return;
    await storageService.saveImage(_state.output!);
  }

  int _mapSliderToQuality(double value) {
    if (value < 0.33) return 30; // Low
    if (value < 0.66) return 60; // Medium
    return 85; // High
  }
}
