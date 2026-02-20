import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/image_picker_service.dart';
import '../../services/format_service.dart';
import '../../services/storage_service.dart';
import 'convert_view_model.dart';
import 'convert_state.dart';

class ConvertScreen extends StatelessWidget {
  const ConvertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => ImagePickerService()),
        Provider(create: (_) => FormatService()),
        Provider(create: (_) => StorageService()),
        ChangeNotifierProvider(
          create: (context) => ConvertViewModel(
            context.read<ImagePickerService>(),
            context.read<FormatService>(),
            context.read<StorageService>(),
          ),
        ),
      ],
      child: Consumer<ConvertViewModel>(
        builder: (context, vm, _) {
          final ConvertState state = vm.state;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Convert Format'),
              centerTitle: true,
            ),

            // Full-screen layout, not dialog
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // White surface section (NOT centered)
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

                          DropdownButtonFormField<ImageFormat>(
                            value: state.format,
                            decoration: const InputDecoration(
                              labelText: 'Select Format',
                              filled: true,
                              fillColor: Color(0xFFF9FAFB),
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (value) {
                              if (value != null) {
                                vm.setFormat(value);
                              }
                            },
                            items: const [
                              DropdownMenuItem(
                                value: ImageFormat.jpg,
                                child: Text('JPG'),
                              ),
                              DropdownMenuItem(
                                value: ImageFormat.png,
                                child: Text('PNG'),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          ElevatedButton(
                            onPressed: state.loading || state.original == null
                                ? null
                                : vm.convert,
                            child: state.loading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text('Convert'),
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
}
