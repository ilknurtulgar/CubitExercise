import 'package:flutter/material.dart';
import 'package:todo_cubit/core/widgets/responsive_gap.dart';

import '../../../../common/constants/app_strings.dart';
import 'add_text_field.dart';
import 'todo_bottom_sheet_footer.dart';

class BottomSheetBody extends StatelessWidget {
  const BottomSheetBody({
    super.key,
    required TextEditingController titleController,
    required TextEditingController subtitleController,
  }) : _titleController = titleController,
       _subtitleController = subtitleController;

  final TextEditingController _titleController;
  final TextEditingController _subtitleController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AddTextField(controller: _titleController, hintText: AppStrings.title),
        AddTextField(
          controller: _subtitleController,
          hintText: AppStrings.subtitle,
        ),
        ResponsiveGap(15),
        ToDoBottomSheetFooter(
          titleController: _titleController,
          subtitleController: _subtitleController,
        ),
      ],
    );
  }
}
