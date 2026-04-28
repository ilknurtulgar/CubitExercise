import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_cubit/app/features/data/models/todo_model.dart';

import '../../../common/constants/app_strings.dart';

class TodoDatasource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _store = FirebaseFirestore.instance;

  Future<bool> addTodo(TodoModel todo) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) {
      debugPrint(AppStrings.noUserInfo);
      return false;
    }
    await _store
        .collection(AppStrings.userPath)
        .doc(userId)
        .collection(AppStrings.todoPath)
        .doc(todo.id)
        .set(todo.toMap());
    return true;
  }

  Future<List<TodoModel>> getTodosByDate({required DateTime createdAt}) async {
    final user = _auth.currentUser?.uid;
    if (user == null) return [];

    final collection = _store
        .collection(AppStrings.userPath)
        .doc(user)
        .collection(AppStrings.todoPath);
    final startOfDay = DateTime(createdAt.year, createdAt.month, createdAt.day);
    final endOfDay = startOfDay.add(Duration(days: 1));

    final querySnapshot = await collection
    .where('createdAt',isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
    .where('createdAt', isLessThan: Timestamp.fromDate(endOfDay))
    .get();
  
    return  querySnapshot.docs.map((doc) => TodoModel.fromMap(doc.data()))
    .toList();
  }

  Future<void> updateIsDone(String uid, bool isDone)async{
      await _store.collection(AppStrings.userPath)
      .doc(uid)
      .collection(AppStrings.todoPath)
      .update({
        'isDone' : isDone,
      });
  }
}
