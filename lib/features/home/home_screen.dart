import 'package:flutter/material.dart';
import 'tool_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 184, 148, 241),
      appBar: AppBar(
        title: const Text(
          'Image Tools',
          style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.2),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 120, 57, 156),
        foregroundColor: const Color.fromARGB(255, 237, 238, 240),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1, // 👈 square cards
          children: [
            ToolCard(
              title: 'Resize Image',
              subtitle: 'Custom dimensions',
              icon: Icons.photo_size_select_large,
              onTap: () {
                Navigator.pushNamed(context, '/resize');
              },
            ),
            ToolCard(
              title: 'Compress Image',
              subtitle: 'Reduce file size',
              icon: Icons.compress,
              onTap: () {
                Navigator.pushNamed(context, '/compress');
              },
            ),
            ToolCard(
              title: 'Convert Format',
              subtitle: 'JPG / PNG',
              icon: Icons.transform,
              onTap: () {
                Navigator.pushNamed(context, '/convert');
              },
            ),
          ],
        ),
      ),
    );
  }
}
