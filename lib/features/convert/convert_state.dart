import 'dart:io';
import '../../services/format_service.dart';

class ConvertState {
  final File? original;
  final File? output;
  final ImageFormat format;
  final bool loading;

  ConvertState({
    this.original,
    this.output,
    this.format = ImageFormat.jpg,
    this.loading = false,
  });

  ConvertState copyWith({
    File? original,
    File? output,
    ImageFormat? format,
    bool? loading,
  }) {
    return ConvertState(
      original: original ?? this.original,
      output: output ?? this.output,
      format: format ?? this.format,
      loading: loading ?? this.loading,
    );
  }
}
