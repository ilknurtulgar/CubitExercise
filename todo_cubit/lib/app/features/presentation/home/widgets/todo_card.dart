import 'package:flutter/material.dart';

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
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey,width: 0.5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          IconButton(onPressed: (){},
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