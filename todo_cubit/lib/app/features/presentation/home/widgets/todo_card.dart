import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/features/presentation/home/cubit/home_cubit.dart';

import '../../../../common/widgets/textstyles/app_text.dart';
import '../../../data/models/todo_model.dart';
import 'status_container.dart';

class TodoCard extends StatelessWidget {
  final TodoModel todo;
  const TodoCard({
    super.key, required this.todo
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey,width: 0.5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          IconButton(
          padding: EdgeInsets.all(5),
        onPressed: (){
          context.read<HomeCubit>().updateIsDone(!todo.isDone);
        },
      icon: Icon(Icons.circle_outlined)),
        Expanded(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,  
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText.title(todo.title, Colors.black),
                if (todo.subtitle.isNotEmpty)
                  AppText.body(todo.subtitle, Colors.black54),
        ],)),

        StatusContainer(status: todo.status),
        ],
      ),
    );
  }
}


// ListTile(title: AppText.title(todo.title,Colors.black),  
//     subtitle: AppText.body(todo.subtitle, Colors.black),
//     trailing: StatusContainer(status: todo.status),
//     leading: IconButton(onPressed: (){
    
//     },
//      icon: Icon(Icons.circle_outlined)),
//     shape: RoundedRectangleBorder(
//     borderRadius: BorderRadius.circular(30)
//     ,side: BorderSide(width: 0.5)),   
//     );