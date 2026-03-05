import 'package:flutter/material.dart';

enum TodoStatus {
  canWait, //yeşil
  moderate, //sarı
  urgent, //kırmızı
}

List<Color> todoStatusColor = [
  Colors.green.shade300,
  Colors.yellow.shade300,
  Colors.red.shade300,
];
