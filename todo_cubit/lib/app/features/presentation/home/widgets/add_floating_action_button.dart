import 'package:flutter/material.dart';

import '../../../../common/constants/app_colors.dart';
import 'to_do_add_bottom_sheet.dart';

class AddFloatingActionButton extends StatelessWidget {
  const AddFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          builder: (context) => ToDoAddBottomSheet(),
        );
      },
      backgroundColor: AppColors.purple,
      elevation: 5,
      shape: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
      child: Icon(Icons.add, color: AppColors.white),
    );
  }
}
