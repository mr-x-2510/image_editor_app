import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Tools',
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
      builder: (context, child) {
        return Stack(
          children: [
            child!,
            const Positioned(
              left: 0,
              right: 0,
              bottom: 12,
              child: IgnorePointer(),
            ),
          ],
        );
      },
    );
  }
}
