

import 'dart:ui';

Color parseColor(String hexString) {
  final hex = hexString.replaceAll('#', '');
  return Color(int.parse('FF$hex', radix: 16));
}