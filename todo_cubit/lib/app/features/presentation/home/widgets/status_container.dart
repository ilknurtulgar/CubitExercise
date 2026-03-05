import 'package:flutter/material.dart';
import 'package:todo_cubit/app/common/enum/todo_status.dart';

class StatusContainer extends StatelessWidget {
  final TodoStatus status;
  const StatusContainer({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      height: 30,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey,width: 1),
        borderRadius: BorderRadius.circular(10),
        color: todoStatusColor[status.index]
      ),
      child: Text(status.name,style: TextStyle(fontWeight: FontWeight.w400),),
    );
  }
}