import 'dart:io';
import 'package:flutter/material.dart';
import '../../services/image_picker_service.dart';
import '../../services/storage_service.dart';
import '../../controllers/image_process_controller.dart';
import 'resize_state.dart';

class ResizeViewModel extends ChangeNotifier {
  final ImagePickerService pickerService;
  final ImageProcessController controller;
  final StorageService storageService;

  ResizeState _state = ResizeState();
  ResizeState get state => _state;

  ResizeViewModel(this.pickerService, this.controller, this.storageService);

  Future<void> pickImage() async {
    final File? file = await pickerService.pickFromGallery();
    if (file == null) return;

    _state = _state.copyWith(original: file, output: null);
    notifyListeners();
  }

  Future<void> resize(int width, int height) async {
    if (_state.original == null) return;

    _state = _state.copyWith(loading: true);
    notifyListeners();

    final File resized = await controller.resizeImage(
      input: _state.original!,
      width: width,
      height: height,
    );

    _state = _state.copyWith(output: resized, loading: false);
    notifyListeners();
  }

  Future<void> save() async {
    if (_state.output == null) return;
    await storageService.saveImage(_state.output!);
  }
}
