import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/enum/todo_status.dart';
import '../../../../common/widgets/dialogs/info_alert_diaolog.dart';
import '../cubit/home_cubit.dart';

class AddTodoButton extends StatelessWidget {
  const AddTodoButton({
    super.key,
    required this.titleController,
    required this.subtitleController,
    required this.selectedStatus,
  });

  final TextEditingController titleController;
  final TextEditingController subtitleController;
  final TodoStatus selectedStatus;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        if (titleController.text.isNotEmpty) {
          context.read<HomeCubit>().addTodo(
            titleController.text,
            subtitleController.text,
            selectedStatus,
          );
          Navigator.pop(context);
        } else {
          InfoAlertDiaolog.show(context, AppStrings.emptyTaskTitle);
        }
      },
      icon: Icon(
        Icons.arrow_circle_up_outlined,
        size: 35,
        color: AppColors.purple,
      ),
    );
  }
}
