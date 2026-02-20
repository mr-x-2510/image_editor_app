import 'dart:io';
import 'package:flutter/material.dart';
import '../../services/image_picker_service.dart';
import '../../services/format_service.dart';
import '../../services/storage_service.dart';
import 'convert_state.dart';

class ConvertViewModel extends ChangeNotifier {
  final ImagePickerService pickerService;
  final FormatService formatService;
  final StorageService storageService;

  ConvertState _state = ConvertState();
  ConvertState get state => _state;

  ConvertViewModel(this.pickerService, this.formatService, this.storageService);

  Future<void> pickImage() async {
    final File? file = await pickerService.pickFromGallery();
    if (file == null) return;

    _state = _state.copyWith(original: file, output: null);
    notifyListeners();
  }

  void setFormat(ImageFormat format) {
    _state = _state.copyWith(format: format);
    notifyListeners();
  }

  Future<void> convert() async {
    if (_state.original == null) return;

    _state = _state.copyWith(loading: true);
    notifyListeners();

    final File result = formatService.convert(
      input: _state.original!,
      format: _state.format,
    );

    _state = _state.copyWith(output: result, loading: false);
    notifyListeners();
  }

  Future<void> save() async {
    if (_state.output == null) return;
    await storageService.saveImage(_state.output!);
  }
}
