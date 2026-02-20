import 'dart:io';

class ResizeState {
  final File? original;
  final File? output;
  final bool loading;

  ResizeState({this.original, this.output, this.loading = false});

  ResizeState copyWith({File? original, File? output, bool? loading}) {
    return ResizeState(
      original: original ?? this.original,
      output: output ?? this.output,
      loading: loading ?? this.loading,
    );
  }
}
