import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:todo_cubit/app/features/data/datasources/todo_datasource.dart';
import 'package:todo_cubit/app/features/data/models/todo_model.dart';
import 'package:todo_cubit/app/features/data/repositories/todo/todo_repository.dart';
import 'package:todo_cubit/core/result/result.dart';
import 'package:uuid/uuid.dart';

import '../../../../common/constants/app_strings.dart';
import '../../../../common/enum/todo_status.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoDatasource _todoDatasource;
  TodoRepositoryImpl(this._todoDatasource);

  @override
  Future<Result<void>> addTodo(
    String title,
    String subtitle,
    TodoStatus status,
    DateTime createdAt
  ) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return Result.error(AppStrings.noUserInfo);

    final newTodo = TodoModel(
      id: Uuid().v4(),
      createdAt: createdAt,
      isDone: false,
      status: status,
      subtitle: subtitle,
      title: title,
      userId: userId,
    );
    final result = await _todoDatasource.addTodo(newTodo);
    if (result) {
      return Result.success(data: null);
    }
    return Result.error(AppStrings.userNull);
  }

  @override
  Future<Result<List<TodoModel>>> getTodosByDate(DateTime createdAt) async{
    try {
      final todos = await _todoDatasource.getTodosByDate(createdAt: createdAt);
      return Result.success(data: todos);
    } catch (e) {
      debugPrint("errorr: ${e.toString()}");
      return Result.error(e.toString());
      
    }
  }
  
  @override
  Future<Result<void>> updateIsDone(bool isDone)async{
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if(currentUser != null){
        await _todoDatasource.updateIsDone(currentUser.uid, isDone);
        return Result.success(data: null);
      }
      return Result.error(AppStrings.noUserInfo);
    } catch (e) {
      debugPrint(e.toString());
      return Result.error(e.toString());
      
    }
  }
}
