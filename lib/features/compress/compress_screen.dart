import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/image_picker_service.dart';
import '../../services/compression_service.dart';
import '../../services/storage_service.dart';
import 'compress_view_model.dart';
import 'compress_state.dart';

class CompressScreen extends StatelessWidget {
  const CompressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => ImagePickerService()),
        Provider(create: (_) => CompressionService()),
        Provider(create: (_) => StorageService()),
        ChangeNotifierProvider(
          create: (context) => CompressViewModel(
            context.read<ImagePickerService>(),
            context.read<CompressionService>(),
            context.read<StorageService>(),
          ),
        ),
      ],
      child: Consumer<CompressViewModel>(
        builder: (context, vm, _) {
          final CompressState state = vm.state;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Compress Image'),
              centerTitle: true,
            ),

            // Full-screen layout like ConvertScreen
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ElevatedButton(
                            onPressed: vm.pickImage,
                            child: const Text('Pick Image'),
                          ),
                          const SizedBox(height: 16),
                          if (state.original != null)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                state.original!,
                                height: 140,
                                fit: BoxFit.contain,
                              ),
                            ),
                          const SizedBox(height: 24),
                          const Text(
                            'Compression Level',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Slider(
                            value: _qualityToSlider(state.quality),
                            onChanged: vm.updateQuality,
                          ),
                          Text(
                            _qualityLabel(state.quality),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: state.loading || state.original == null
                                ? null
                                : vm.compress,
                            child: state.loading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text('Compress'),
                          ),
                          if (state.output != null) ...[
                            const SizedBox(height: 24),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                state.output!,
                                height: 140,
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (state.originalBytes != null &&
                                state.compressedBytes != null)
                              _sizeInfo(
                                state.originalBytes!,
                                state.compressedBytes!,
                              ),
                            const SizedBox(height: 12),
                            ElevatedButton.icon(
                              onPressed: () async {
                                await vm.save();
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Saved to Gallery'),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.download),
                              label: const Text('Save Image'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  double _qualityToSlider(int quality) {
    if (quality <= 30) return 0.0;
    if (quality <= 60) return 0.5;
    return 1.0;
  }

  String _qualityLabel(int quality) {
    if (quality <= 30) return 'Low (Smaller size)';
    if (quality <= 60) return 'Medium (Balanced)';
    return 'High (Best quality)';
  }

  Widget _sizeInfo(int original, int compressed) {
    final double originalMb = original / (1024 * 1024);
    final double compressedMb = compressed / (1024 * 1024);
    final int saved = ((1 - (compressed / original)) * 100).round();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Original: ${originalMb.toStringAsFixed(2)} MB'),
          Text('Compressed: ${compressedMb.toStringAsFixed(2)} MB'),
          Text('Saved: $saved%'),
        ],
      ),
    );
  }
}
