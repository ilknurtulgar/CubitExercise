import 'package:todo_cubit/app/features/data/models/todo_model.dart';

import '../../../../../core/result/result.dart';
import '../../../../common/enum/todo_status.dart';

abstract class TodoRepository {
  Future<Result<void>> addTodo(
    String title,
    String subtitle,
    TodoStatus status,
    DateTime createdAt,

  );

  Future<Result<List<TodoModel>>> getTodosByDate(DateTime createdAt);
  Future<Result<void>> updateIsDone(bool isDone);
}
