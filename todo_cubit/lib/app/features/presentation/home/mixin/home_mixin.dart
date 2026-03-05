import 'package:flutter/material.dart';

mixin HomeMixin<T extends StatefulWidget> on State<T> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController subtitleController = TextEditingController();

  void controllerDispose() {
    titleController.dispose();
    subtitleController.dispose();
  }
}
