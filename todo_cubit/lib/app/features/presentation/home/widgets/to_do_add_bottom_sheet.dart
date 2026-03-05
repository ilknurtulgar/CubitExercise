import 'package:flutter/material.dart';
import 'package:todo_cubit/app/features/presentation/home/mixin/home_mixin.dart';
import 'bottom_sheet_body.dart';

class ToDoAddBottomSheet extends StatefulWidget {
  const ToDoAddBottomSheet({super.key});

  @override
  State<ToDoAddBottomSheet> createState() => _ToDoAddBottomSheetState();
}

class _ToDoAddBottomSheetState extends State<ToDoAddBottomSheet>
    with HomeMixin {
  @override
  void dispose() {
    controllerDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom * 0.85,
      ),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).colorScheme.surface,
        ),
        width: double.infinity,
        height: MediaQuery.of(context).size.height / 3.5,
        child: BottomSheetBody(
          titleController: titleController,
          subtitleController: subtitleController,
        ),
      ),
    );
  }
}
