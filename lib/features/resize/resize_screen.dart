import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/image_picker_service.dart';
import '../../services/dimension_service.dart';
import '../../services/storage_service.dart';
import '../../controllers/image_process_controller.dart';
import 'resize_view_model.dart';
import 'resize_state.dart';

class ResizeScreen extends StatelessWidget {
  const ResizeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final widthCtrl = TextEditingController();
    final heightCtrl = TextEditingController();

    return MultiProvider(
      providers: [
        Provider(create: (_) => ImagePickerService()),
        Provider(create: (_) => DimensionService()),
        Provider(
          create: (context) =>
              ImageProcessController(context.read<DimensionService>()),
        ),
        Provider(create: (_) => StorageService()),
        ChangeNotifierProvider(
          create: (context) => ResizeViewModel(
            context.read<ImagePickerService>(),
            context.read<ImageProcessController>(),
            context.read<StorageService>(),
          ),
        ),
      ],
      child: Consumer<ResizeViewModel>(
        builder: (context, vm, _) {
          final ResizeState state = vm.state;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Resize Image'),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ✅ WHITE CONVERT-STYLE BOX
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

                        const SizedBox(height: 20),

                        TextField(
                          controller: widthCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Width (px)',
                          ),
                        ),

                        const SizedBox(height: 12),

                        TextField(
                          controller: heightCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Height (px)',
                          ),
                        ),

                        const SizedBox(height: 24),

                        ElevatedButton(
                          onPressed: state.loading
                              ? null
                              : () => vm.resize(
                                  int.parse(widthCtrl.text),
                                  int.parse(heightCtrl.text),
                                ),
                          child: state.loading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text('Resize'),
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
                                  behavior: SnackBarBehavior.floating,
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
          );
        },
      ),
    );
  }
}
