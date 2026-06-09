import 'package:flutter/material.dart';

class Responsive {
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= 800;
  }

  static bool isPhone(BuildContext context) {
    return MediaQuery.of(context).size.width < 800;
  }
}