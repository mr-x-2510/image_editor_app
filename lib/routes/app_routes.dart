import 'package:flutter/material.dart';
import '../features/home/home_screen.dart';
import '../features/resize/resize_screen.dart';
import '../features/compress/compress_screen.dart';
import '../features/convert/convert_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const resize = '/resize';
  static const compress = '/compress';
  static const convert = '/convert';

  static final Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreen(),
    resize: (context) => const ResizeScreen(),
    compress: (context) => const CompressScreen(),
    convert: (context) => const ConvertScreen(),
  };
}
