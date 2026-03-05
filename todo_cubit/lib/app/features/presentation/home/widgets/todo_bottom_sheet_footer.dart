import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/features/presentation/home/cubit/home_state.dart';

import '../../../../common/enum/todo_status.dart';
import '../cubit/home_cubit.dart';
import 'add_to_do_button.dart';
import 'status_selected_chip.dart';

class ToDoBottomSheetFooter extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController subtitleController;
  const ToDoBottomSheetFooter({
    super.key,
    required this.titleController,
    required this.subtitleController,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.selectedStatus != current.selectedStatus,
      builder: (BuildContext context, HomeState state) {
        return Row(
          children: [
            Flexible(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(3, (index) {
                  return StatusSelectedChip(
                    index: index,
                    selectedStatus: state.selectedStatus,
                    onTap: () {
                      context.read<HomeCubit>().selectStatus(
                        TodoStatus.values[index],
                      );
                    },
                  );
                }),
              ),
            ),
            AddTodoButton(
              titleController: titleController,
              subtitleController: subtitleController,
              selectedStatus: state.selectedStatus,
            ),
          ],
        );
      },
    );
  }
}
