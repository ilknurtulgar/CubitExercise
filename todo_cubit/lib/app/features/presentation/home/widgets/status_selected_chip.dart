import 'package:flutter/material.dart';

import '../../../../common/constants/app_colors.dart';
import '../../../../common/enum/todo_status.dart';

class StatusSelectedChip extends StatelessWidget {
  const StatusSelectedChip({
    super.key,
    required this.index,
    required this.selectedStatus,
   this.onTap,
  });

  final int index;
  final TodoStatus selectedStatus;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final status = TodoStatus.values[index];
    final isSelected = selectedStatus == status;

    return ChoiceChip(
      label: Text(status.name,style: TextStyle(fontWeight: FontWeight.w400),),
      showCheckmark: false,
      side: BorderSide(
        color: isSelected ? AppColors.black : Colors.transparent,
        width: 1,
      ),
      selectedColor: todoStatusColor[index],

      backgroundColor: todoStatusColor[index],
      selected: isSelected,
      onSelected: (_) => onTap?.call(),
    );
  }
}
