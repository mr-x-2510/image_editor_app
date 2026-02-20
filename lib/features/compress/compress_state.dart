import 'dart:io';

class CompressState {
  final File? original;
  final File? output;
  final int quality;
  final bool loading;

  final int? originalBytes;
  final int? compressedBytes;

  CompressState({
    this.original,
    this.output,
    this.quality = 70,
    this.loading = false,
    this.originalBytes,
    this.compressedBytes,
  });

  CompressState copyWith({
    File? original,
    File? output,
    int? quality,
    bool? loading,
    int? originalBytes,
    int? compressedBytes,
  }) {
    return CompressState(
      original: original ?? this.original,
      output: output ?? this.output,
      quality: quality ?? this.quality,
      loading: loading ?? this.loading,
      originalBytes: originalBytes ?? this.originalBytes,
      compressedBytes: compressedBytes ?? this.compressedBytes,
    );
  }
}
