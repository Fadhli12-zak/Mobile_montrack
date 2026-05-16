import 'package:flutter/material.dart';
import 'package:shopivia/layout.dart';
import 'screens/home.dart';

class AppRoutes {
  static const home = "/home";
  static const layout = "/layout";
  static Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreeen(),
    layout: (context) => const Layout()
  };
}
