import 'package:flutter/material.dart';

class ColorParser {
  static Color fromHex(String hex) {
    final cleaned = hex.replaceAll('#', '').trim();
    final full = cleaned.length == 6 ? 'FF$cleaned' : cleaned;
    return Color(int.parse(full, radix: 16));
  }
}