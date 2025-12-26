import 'package:flutter/material.dart';

class Responsive {
  static double w(BuildContext c) => MediaQuery.of(c).size.width;
  static double h(BuildContext c) => MediaQuery.of(c).size.height;
}
